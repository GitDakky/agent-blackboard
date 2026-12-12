-- Ghost Agent Workspace Protocol Helpers
-- Convenience functions for coordinated multi-agent work over the base schema.

-- -----------------------------------------------------------------------------
-- Run lifecycle
-- -----------------------------------------------------------------------------

create or replace function workspace_start_run(
  p_agent_name text,
  p_role text,
  p_goal text,
  p_parent_run_id uuid default null,
  p_metadata jsonb default '{}'::jsonb
)
returns uuid
language plpgsql
as $$
declare
  v_run_id uuid;
begin
  insert into agent_runs (parent_run_id, agent_name, role, status, goal, metadata)
  values (p_parent_run_id, p_agent_name, p_role, 'running', p_goal, coalesce(p_metadata, '{}'::jsonb))
  returning id into v_run_id;

  insert into events (run_id, event_type, payload)
  values (v_run_id, 'run.started', jsonb_build_object('agent_name', p_agent_name, 'role', p_role, 'goal', p_goal));

  return v_run_id;
end;
$$;

create or replace function workspace_finish_run(
  p_run_id uuid,
  p_status run_status,
  p_summary text default null,
  p_metadata jsonb default '{}'::jsonb
)
returns agent_runs
language plpgsql
as $$
declare
  v_run agent_runs;
begin
  if p_status not in ('succeeded', 'failed', 'cancelled') then
    raise exception 'finish status must be terminal, got %', p_status;
  end if;

  update agent_runs
  set status = p_status,
      finished_at = now(),
      summary = coalesce(p_summary, summary),
      metadata = metadata || coalesce(p_metadata, '{}'::jsonb)
  where id = p_run_id
  returning * into v_run;

  if not found then
    raise exception 'run not found: %', p_run_id;
  end if;

  insert into events (run_id, event_type, payload)
  values (p_run_id, 'run.finished', jsonb_build_object('status', p_status, 'summary', p_summary));

  return v_run;
end;
$$;

-- -----------------------------------------------------------------------------
-- Task queue and leases
-- -----------------------------------------------------------------------------

create or replace function workspace_create_task(
  p_run_id uuid,
  p_title text,
  p_description text default null,
  p_owner text default null,
  p_priority integer default 0,
  p_blocked_by uuid[] default '{}'::uuid[],
  p_metadata jsonb default '{}'::jsonb
)
returns uuid
language plpgsql
as $$
declare
  v_task_id uuid;
begin
  insert into tasks (run_id, title, description, status, owner, priority, blocked_by, metadata)
  values (
    p_run_id,
    p_title,
    p_description,
    case when cardinality(coalesce(p_blocked_by, '{}'::uuid[])) > 0 then 'blocked'::task_status else 'queued'::task_status end,
    p_owner,
    p_priority,
    coalesce(p_blocked_by, '{}'::uuid[]),
    coalesce(p_metadata, '{}'::jsonb)
  )
  returning id into v_task_id;

  insert into events (run_id, task_id, event_type, payload)
  values (p_run_id, v_task_id, 'task.created', jsonb_build_object('title', p_title, 'owner', p_owner, 'priority', p_priority));

  return v_task_id;
end;
$$;

create or replace function workspace_claim_next_task(
  p_owner text,
  p_lease_minutes integer default 15,
  p_run_id uuid default null
)
returns tasks
language plpgsql
as $$
declare
  v_task tasks;
begin
  if p_owner is null or length(trim(p_owner)) = 0 then
    raise exception 'owner is required';
  end if;

  if p_lease_minutes <= 0 then
    raise exception 'lease minutes must be positive';
  end if;

  with candidate as (
    select t.id
    from tasks t
    where t.status in ('queued', 'in_progress')
      and (p_run_id is null or t.run_id = p_run_id)
      and (t.owner is null or t.owner = p_owner)
      and (t.lease_expires_at is null or t.lease_expires_at <= now())
      and not exists (
        select 1
        from unnest(t.blocked_by) dep(id)
        join tasks dep_task on dep_task.id = dep.id
        where dep_task.status != 'completed'
      )
    order by t.priority desc, t.created_at asc
    for update skip locked
    limit 1
  )
  update tasks t
  set status = 'in_progress',
      owner = p_owner,
      lease_owner = p_owner,
      lease_expires_at = now() + make_interval(mins => p_lease_minutes)
  from candidate
  where t.id = candidate.id
  returning t.* into v_task;

  if v_task.id is not null then
    insert into events (run_id, task_id, event_type, payload)
    values (v_task.run_id, v_task.id, 'task.claimed', jsonb_build_object('owner', p_owner, 'lease_minutes', p_lease_minutes));
  end if;

  return v_task;
end;
$$;

create or replace function workspace_complete_task(
  p_task_id uuid,
  p_owner text,
  p_summary text default null,
  p_metadata jsonb default '{}'::jsonb
)
returns tasks
language plpgsql
as $$
declare
  v_task tasks;
begin
  update tasks
  set status = 'completed',
      lease_owner = null,
      lease_expires_at = null,
      metadata = metadata || coalesce(p_metadata, '{}'::jsonb)
  where id = p_task_id
    and (lease_owner is null or lease_owner = p_owner or lease_expires_at <= now())
  returning * into v_task;

  if not found then
    raise exception 'task not found or lease owned by another worker: %', p_task_id;
  end if;

  if p_summary is not null then
    insert into observations (run_id, task_id, kind, content, source, confidence)
    values (v_task.run_id, v_task.id, 'handoff', p_summary, p_owner, 1.0);
  end if;

  update tasks dependent
  set status = 'queued'
  where dependent.status = 'blocked'
    and p_task_id = any(dependent.blocked_by)
    and not exists (
      select 1
      from unnest(dependent.blocked_by) dep(id)
      join tasks dep_task on dep_task.id = dep.id
      where dep_task.status != 'completed'
    );

  insert into events (run_id, task_id, event_type, payload)
  values (v_task.run_id, v_task.id, 'task.completed', jsonb_build_object('owner', p_owner, 'summary', p_summary));

  return v_task;
end;
$$;

create or replace function workspace_block_task(
  p_task_id uuid,
  p_reason text,
  p_owner text default null
)
returns tasks
language plpgsql
as $$
declare
  v_task tasks;
begin
  update tasks
  set status = 'blocked',
      lease_owner = null,
      lease_expires_at = null
  where id = p_task_id
  returning * into v_task;

  if not found then
    raise exception 'task not found: %', p_task_id;
  end if;

  insert into observations (run_id, task_id, kind, content, source, confidence)
  values (v_task.run_id, v_task.id, 'blocker', p_reason, p_owner, 1.0);

  insert into events (run_id, task_id, event_type, payload)
  values (v_task.run_id, v_task.id, 'task.blocked', jsonb_build_object('reason', p_reason, 'owner', p_owner));

  return v_task;
end;
$$;

-- -----------------------------------------------------------------------------
-- Memory writes
-- -----------------------------------------------------------------------------

create or replace function workspace_record_observation(
  p_run_id uuid,
  p_task_id uuid,
  p_kind observation_kind,
  p_content text,
  p_source text default null,
  p_confidence numeric default null,
  p_metadata jsonb default '{}'::jsonb
)
returns uuid
language plpgsql
as $$
declare
  v_observation_id uuid;
begin
  insert into observations (run_id, task_id, kind, content, source, confidence, metadata)
  values (p_run_id, p_task_id, p_kind, p_content, p_source, p_confidence, coalesce(p_metadata, '{}'::jsonb))
  returning id into v_observation_id;

  insert into events (run_id, task_id, event_type, payload)
  values (p_run_id, p_task_id, 'observation.recorded', jsonb_build_object('kind', p_kind, 'source', p_source));

  return v_observation_id;
end;
$$;

create or replace function workspace_record_decision(
  p_run_id uuid,
  p_task_id uuid,
  p_decision text,
  p_rationale text default null,
  p_alternatives jsonb default '[]'::jsonb
)
returns uuid
language plpgsql
as $$
declare
  v_decision_id uuid;
begin
  insert into decisions (run_id, task_id, decision, rationale, alternatives)
  values (p_run_id, p_task_id, p_decision, p_rationale, coalesce(p_alternatives, '[]'::jsonb))
  returning id into v_decision_id;

  insert into events (run_id, task_id, event_type, payload)
  values (p_run_id, p_task_id, 'decision.recorded', jsonb_build_object('decision', p_decision));

  return v_decision_id;
end;
$$;

create or replace function workspace_record_artifact(
  p_run_id uuid,
  p_task_id uuid,
  p_kind artifact_kind,
  p_path_or_url text default null,
  p_content text default null,
  p_metadata jsonb default '{}'::jsonb
)
returns uuid
language plpgsql
as $$
declare
  v_artifact_id uuid;
begin
  insert into artifacts (run_id, task_id, kind, path_or_url, content, metadata)
  values (p_run_id, p_task_id, p_kind, p_path_or_url, p_content, coalesce(p_metadata, '{}'::jsonb))
  returning id into v_artifact_id;

  insert into events (run_id, task_id, event_type, payload)
  values (p_run_id, p_task_id, 'artifact.recorded', jsonb_build_object('kind', p_kind, 'path_or_url', p_path_or_url));

  return v_artifact_id;
end;
$$;

create or replace function workspace_upsert_claim(
  p_entity_type text,
  p_entity_name text,
  p_claim text,
  p_source_type text default null,
  p_source_uri text default null,
  p_source_title text default null,
  p_run_id uuid default null,
  p_confidence numeric default 0.5,
  p_entity_description text default null,
  p_entity_properties jsonb default '{}'::jsonb,
  p_claim_metadata jsonb default '{}'::jsonb
)
returns uuid
language plpgsql
as $$
declare
  v_entity_id uuid;
  v_source_id uuid;
  v_claim_id uuid;
begin
  insert into entities (entity_type, name, description, properties)
  values (p_entity_type, p_entity_name, p_entity_description, coalesce(p_entity_properties, '{}'::jsonb))
  on conflict (entity_type, name) do update
  set description = coalesce(excluded.description, entities.description),
      properties = entities.properties || excluded.properties
  returning id into v_entity_id;

  if p_source_type is not null then
    insert into sources (source_type, uri, title)
    values (p_source_type, p_source_uri, p_source_title)
    on conflict (source_type, uri) do update
    set title = coalesce(excluded.title, sources.title)
    returning id into v_source_id;
  end if;

  insert into claims (entity_id, source_id, run_id, claim, confidence, metadata)
  values (v_entity_id, v_source_id, p_run_id, p_claim, p_confidence, coalesce(p_claim_metadata, '{}'::jsonb))
  returning id into v_claim_id;

  insert into events (run_id, event_type, payload)
  values (p_run_id, 'claim.upserted', jsonb_build_object('entity_type', p_entity_type, 'entity_name', p_entity_name, 'claim_id', v_claim_id));

  return v_claim_id;
end;
$$;

-- -----------------------------------------------------------------------------
-- Query helpers
-- -----------------------------------------------------------------------------

create or replace function workspace_search_knowledge(p_query text, p_limit integer default 10)
returns table(
  claim_id uuid,
  entity_type text,
  entity_name text,
  claim text,
  confidence numeric,
  source_uri text,
  rank real
)
language sql
stable
as $$
  select
    kc.claim_id,
    kc.entity_type,
    kc.entity_name,
    kc.claim,
    kc.confidence,
    kc.source_uri,
    ts_rank(
      to_tsvector('english', coalesce(kc.entity_name, '') || ' ' || coalesce(kc.claim, '')),
      plainto_tsquery('english', p_query)
    ) as rank
  from knowledge_claims kc
  where to_tsvector('english', coalesce(kc.entity_name, '') || ' ' || coalesce(kc.claim, '')) @@ plainto_tsquery('english', p_query)
  order by rank desc, confidence desc, kc.created_at desc
  limit greatest(p_limit, 1);
$$;
