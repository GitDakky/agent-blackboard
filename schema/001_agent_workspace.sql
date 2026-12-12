-- Ghost Agent Workspace Schema
-- Structured coordination and knowledge model for multi-agent runs on Postgres.

create extension if not exists pgcrypto;

-- -----------------------------------------------------------------------------
-- Typed state
-- -----------------------------------------------------------------------------

do $$
begin
  create type run_status as enum ('queued', 'running', 'succeeded', 'failed', 'cancelled');
exception when duplicate_object then null;
end $$;

do $$
begin
  create type task_status as enum ('queued', 'in_progress', 'blocked', 'review', 'completed', 'failed', 'cancelled');
exception when duplicate_object then null;
end $$;

do $$
begin
  create type observation_kind as enum ('claim', 'fact', 'question', 'risk', 'blocker', 'test_result', 'review_note', 'handoff');
exception when duplicate_object then null;
end $$;

do $$
begin
  create type artifact_kind as enum ('file', 'url', 'diff', 'sql', 'log', 'summary', 'dataset', 'other');
exception when duplicate_object then null;
end $$;

-- Test helper. Useful for lightweight SQL assertions in psql-based tests.
create or replace function raise_exception(message text)
returns boolean
language plpgsql
as $$
begin
  raise exception '%', message;
end;
$$;

-- -----------------------------------------------------------------------------
-- Shared timestamp trigger
-- -----------------------------------------------------------------------------

create or replace function set_updated_at()
returns trigger
language plpgsql
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

-- -----------------------------------------------------------------------------
-- Agent run and task coordination
-- -----------------------------------------------------------------------------

create table if not exists agent_runs (
  id uuid primary key default gen_random_uuid(),
  parent_run_id uuid references agent_runs(id) on delete set null,
  agent_name text not null check (length(trim(agent_name)) > 0),
  role text not null check (length(trim(role)) > 0),
  status run_status not null default 'queued',
  goal text not null check (length(trim(goal)) > 0),
  started_at timestamptz not null default now(),
  finished_at timestamptz,
  summary text,
  metadata jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  check (finished_at is null or finished_at >= started_at)
);

drop trigger if exists trg_agent_runs_updated_at on agent_runs;
create trigger trg_agent_runs_updated_at
before update on agent_runs
for each row execute function set_updated_at();

create index if not exists idx_agent_runs_parent on agent_runs(parent_run_id);
create index if not exists idx_agent_runs_status on agent_runs(status);
create index if not exists idx_agent_runs_metadata_gin on agent_runs using gin(metadata);

create table if not exists tasks (
  id uuid primary key default gen_random_uuid(),
  run_id uuid references agent_runs(id) on delete cascade,
  title text not null check (length(trim(title)) > 0),
  description text,
  status task_status not null default 'queued',
  owner text,
  priority integer not null default 0,
  blocked_by uuid[] not null default '{}'::uuid[],
  lease_owner text,
  lease_expires_at timestamptz,
  due_at timestamptz,
  metadata jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  check ((lease_owner is null and lease_expires_at is null) or (lease_owner is not null and lease_expires_at is not null))
);

drop trigger if exists trg_tasks_updated_at on tasks;
create trigger trg_tasks_updated_at
before update on tasks
for each row execute function set_updated_at();

create index if not exists idx_tasks_run on tasks(run_id);
create index if not exists idx_tasks_status_priority on tasks(status, priority desc, created_at);
create index if not exists idx_tasks_owner on tasks(owner);
create index if not exists idx_tasks_blocked_by_gin on tasks using gin(blocked_by);
create index if not exists idx_tasks_lease on tasks(lease_expires_at) where lease_expires_at is not null;
create index if not exists idx_tasks_metadata_gin on tasks using gin(metadata);

-- -----------------------------------------------------------------------------
-- Working-memory records
-- -----------------------------------------------------------------------------

create table if not exists observations (
  id uuid primary key default gen_random_uuid(),
  run_id uuid references agent_runs(id) on delete cascade,
  task_id uuid references tasks(id) on delete set null,
  kind observation_kind not null,
  content text not null check (length(trim(content)) > 0),
  source text,
  confidence numeric check (confidence is null or (confidence >= 0 and confidence <= 1)),
  metadata jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);

create index if not exists idx_observations_run on observations(run_id);
create index if not exists idx_observations_task on observations(task_id);
create index if not exists idx_observations_kind on observations(kind);
create index if not exists idx_observations_content_fts on observations using gin(to_tsvector('english', content));
create index if not exists idx_observations_metadata_gin on observations using gin(metadata);

create table if not exists decisions (
  id uuid primary key default gen_random_uuid(),
  run_id uuid references agent_runs(id) on delete cascade,
  task_id uuid references tasks(id) on delete set null,
  decision text not null check (length(trim(decision)) > 0),
  rationale text,
  alternatives jsonb not null default '[]'::jsonb,
  created_at timestamptz not null default now()
);

create index if not exists idx_decisions_run on decisions(run_id);
create index if not exists idx_decisions_task on decisions(task_id);
create index if not exists idx_decisions_alternatives_gin on decisions using gin(alternatives);

create table if not exists artifacts (
  id uuid primary key default gen_random_uuid(),
  run_id uuid references agent_runs(id) on delete cascade,
  task_id uuid references tasks(id) on delete set null,
  kind artifact_kind not null,
  path_or_url text,
  content text,
  metadata jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  check (path_or_url is not null or content is not null)
);

create index if not exists idx_artifacts_run on artifacts(run_id);
create index if not exists idx_artifacts_task on artifacts(task_id);
create index if not exists idx_artifacts_kind on artifacts(kind);
create index if not exists idx_artifacts_metadata_gin on artifacts using gin(metadata);

create table if not exists events (
  id bigserial primary key,
  run_id uuid references agent_runs(id) on delete cascade,
  task_id uuid references tasks(id) on delete set null,
  event_type text not null check (length(trim(event_type)) > 0),
  payload jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);

create index if not exists idx_events_run_id_id on events(run_id, id);
create index if not exists idx_events_task_id_id on events(task_id, id);
create index if not exists idx_events_type on events(event_type);
create index if not exists idx_events_payload_gin on events using gin(payload);

-- -----------------------------------------------------------------------------
-- Knowledge model with provenance
-- -----------------------------------------------------------------------------

create table if not exists entities (
  id uuid primary key default gen_random_uuid(),
  entity_type text not null check (length(trim(entity_type)) > 0),
  name text not null check (length(trim(name)) > 0),
  description text,
  properties jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique(entity_type, name)
);

drop trigger if exists trg_entities_updated_at on entities;
create trigger trg_entities_updated_at
before update on entities
for each row execute function set_updated_at();

create index if not exists idx_entities_type_name on entities(entity_type, name);
create index if not exists idx_entities_properties_gin on entities using gin(properties);
create index if not exists idx_entities_name_fts on entities using gin(to_tsvector('english', name || ' ' || coalesce(description, '')));

create table if not exists sources (
  id uuid primary key default gen_random_uuid(),
  source_type text not null check (length(trim(source_type)) > 0),
  uri text,
  title text,
  metadata jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  unique(source_type, uri)
);

create index if not exists idx_sources_type on sources(source_type);
create index if not exists idx_sources_metadata_gin on sources using gin(metadata);

create table if not exists claims (
  id uuid primary key default gen_random_uuid(),
  entity_id uuid references entities(id) on delete cascade,
  source_id uuid references sources(id) on delete set null,
  run_id uuid references agent_runs(id) on delete set null,
  claim text not null check (length(trim(claim)) > 0),
  confidence numeric not null default 0.5 check (confidence >= 0 and confidence <= 1),
  valid_from timestamptz not null default now(),
  valid_until timestamptz,
  metadata jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  check (valid_until is null or valid_until >= valid_from)
);

create index if not exists idx_claims_entity on claims(entity_id);
create index if not exists idx_claims_source on claims(source_id);
create index if not exists idx_claims_run on claims(run_id);
create index if not exists idx_claims_claim_fts on claims using gin(to_tsvector('english', claim));
create index if not exists idx_claims_metadata_gin on claims using gin(metadata);

create table if not exists claim_links (
  from_claim_id uuid not null references claims(id) on delete cascade,
  to_claim_id uuid not null references claims(id) on delete cascade,
  relation text not null check (length(trim(relation)) > 0),
  metadata jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  primary key (from_claim_id, to_claim_id, relation)
);

create index if not exists idx_claim_links_to on claim_links(to_claim_id);
create index if not exists idx_claim_links_relation on claim_links(relation);

-- -----------------------------------------------------------------------------
-- Operational views
-- -----------------------------------------------------------------------------

create or replace view active_tasks as
select
  t.*,
  r.agent_name as run_agent_name,
  r.goal as run_goal,
  (t.lease_expires_at is not null and t.lease_expires_at > now()) as lease_active
from tasks t
left join agent_runs r on r.id = t.run_id
where t.status not in ('completed', 'failed', 'cancelled');

create or replace view run_summaries as
select
  r.id,
  r.parent_run_id,
  r.agent_name,
  r.role,
  r.status,
  r.goal,
  r.started_at,
  r.finished_at,
  count(distinct t.id) as task_count,
  count(distinct t.id) filter (where t.status = 'completed') as completed_task_count,
  count(distinct t.id) filter (where t.status in ('queued', 'in_progress', 'blocked', 'review')) as open_task_count,
  count(distinct o.id) as observation_count,
  count(distinct d.id) as decision_count,
  count(distinct a.id) as artifact_count
from agent_runs r
left join tasks t on t.run_id = r.id
left join observations o on o.run_id = r.id
left join decisions d on d.run_id = r.id
left join artifacts a on a.run_id = r.id
group by r.id;

create or replace view knowledge_claims as
select
  c.id as claim_id,
  e.entity_type,
  e.name as entity_name,
  c.claim,
  c.confidence,
  s.source_type,
  s.uri as source_uri,
  s.title as source_title,
  c.run_id,
  c.created_at
from claims c
left join entities e on e.id = c.entity_id
left join sources s on s.id = c.source_id;
