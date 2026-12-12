begin;

\i /tmp/schema/001_agent_workspace.sql
\i /tmp/schema/002_agent_workspace_protocol.sql

do $$
declare
  v_run_id uuid;
  v_worker_run_id uuid;
  v_task_one uuid;
  v_task_two uuid;
  v_claim_id uuid;
  v_claim_count integer;
  v_event_count integer;
  v_claimed tasks;
  v_claimed_two tasks;
  v_finished agent_runs;
begin
  v_run_id := workspace_start_run('coordinator', 'orchestrator', 'Test protocol helper functions', null, '{"test": true}'::jsonb);
  if v_run_id is null then
    raise exception 'workspace_start_run returned null';
  end if;

  v_worker_run_id := workspace_start_run('worker-1', 'worker', 'Work child task', v_run_id, '{}'::jsonb);

  v_task_one := workspace_create_task(v_run_id, 'First task', 'complete me first', 'worker-1', 10);
  v_task_two := workspace_create_task(v_run_id, 'Second task', 'blocked by first', 'worker-1', 5, array[v_task_one]::uuid[]);

  if not exists (select 1 from tasks where id = v_task_two and status = 'blocked') then
    raise exception 'dependent task was not initially blocked';
  end if;

  v_claimed := workspace_claim_next_task('worker-1', 10, v_run_id);
  if v_claimed.id is distinct from v_task_one or v_claimed.status != 'in_progress' or v_claimed.lease_owner != 'worker-1' then
    raise exception 'expected first task claim, got %', v_claimed.id;
  end if;

  perform workspace_record_observation(v_run_id, v_task_one, 'fact', 'Protocol helpers can record observations', 'test', 0.95);
  perform workspace_record_decision(v_run_id, v_task_one, 'Use SQL helper functions', 'Keeps MCP/CLI callers simple', '["client-side protocol"]'::jsonb);
  perform workspace_record_artifact(v_run_id, v_task_one, 'sql', 'schema/002_agent_workspace_protocol.sql');

  v_claim_id := workspace_upsert_claim(
    'project',
    'ghost-agent-workspace-protocol',
    'Protocol helpers support task claiming and knowledge search',
    'test',
    'local://protocol-test',
    'Protocol test',
    v_run_id,
    0.9
  );

  select count(*) into v_claim_count from workspace_search_knowledge('task claiming knowledge', 5) where claim_id = v_claim_id;
  if v_claim_count != 1 then
    raise exception 'knowledge search did not find inserted claim';
  end if;

  perform workspace_complete_task(v_task_one, 'worker-1', 'first task complete');

  if not exists (select 1 from tasks where id = v_task_two and status = 'queued') then
    raise exception 'dependent task did not unblock';
  end if;

  v_claimed_two := workspace_claim_next_task('worker-1', 10, v_run_id);
  if v_claimed_two.id is distinct from v_task_two then
    raise exception 'expected second task claim, got %', v_claimed_two.id;
  end if;

  perform workspace_block_task(v_task_two, 'waiting for external input', 'worker-1');

  if not exists (select 1 from observations where task_id = v_task_two and kind = 'blocker') then
    raise exception 'block_task did not record blocker observation';
  end if;

  v_finished := workspace_finish_run(v_worker_run_id, 'succeeded', 'worker done');
  if v_finished.status != 'succeeded' or v_finished.finished_at is null then
    raise exception 'finish run failed';
  end if;

  select count(*) into v_event_count from events where run_id in (v_run_id, v_worker_run_id);
  if v_event_count < 10 then
    raise exception 'expected protocol events, got %', v_event_count;
  end if;

  raise notice 'protocol helper test passed';
end $$;

rollback;
