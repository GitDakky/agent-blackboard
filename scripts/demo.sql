\set ON_ERROR_STOP on

\echo 'Starting coordinator run...'
select workspace_start_run(
  'demo-coordinator',
  'orchestrator',
  'Ship a feature with two workers',
  null,
  '{"demo": true}'::jsonb
) as run_id \gset

\echo 'Creating tasks...'
select workspace_create_task(
  :'run_id',
  'Implement API',
  'Add list endpoint',
  'worker-a',
  10
) as task_a \gset

select workspace_create_task(
  :'run_id',
  'Write tests',
  'Blocked until API lands',
  'worker-b',
  5,
  array[:'task_a']::uuid[]
) as task_b \gset

\echo 'Worker A claims and completes...'
select workspace_claim_next_task('worker-a', 15, :'run_id'::uuid) \gx
select workspace_record_observation(
  :'run_id'::uuid,
  :'task_a'::uuid,
  'fact',
  'List endpoint returns JSON with stable pagination fields',
  'worker-a',
  0.95
);
select workspace_record_decision(
  :'run_id'::uuid,
  :'task_a'::uuid,
  'Use cursor-based pagination',
  'Avoids OFFSET cost on large tables'
);
select workspace_upsert_claim(
  'service',
  'api',
  'GET /v1/items returns paginated JSON',
  'agent',
  'demo://run/' || :'run_id',
  'Demo run',
  :'run_id'::uuid,
  0.9
);
select workspace_complete_task(:'task_a'::uuid, 'worker-a', 'API ready for tests');

\echo 'Worker B unblocked — claim and finish...'
select workspace_claim_next_task('worker-b', 15, :'run_id'::uuid) \gx
select workspace_complete_task(:'task_b'::uuid, 'worker-b', 'Tests green');

select workspace_finish_run(:'run_id'::uuid, 'succeeded', 'Demo run succeeded');

\echo 'Knowledge search:'
select claim, confidence, rank
from workspace_search_knowledge('paginated JSON', 3);

\echo 'Run summary:'
select goal, status, task_count, completed_task_count, observation_count
from run_summaries
where id = :'run_id'::uuid;