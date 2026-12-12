#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SCHEMA_FILE="$ROOT_DIR/schema/001_agent_workspace.sql"
CONTAINER_NAME="ghost-agent-workspace-test-$$"
POSTGRES_IMAGE="postgres:16-alpine"
DOCKER_CONFIG_DIR="$(mktemp -d)"
printf '{}\n' > "$DOCKER_CONFIG_DIR/config.json"
export DOCKER_CONFIG="$DOCKER_CONFIG_DIR"

cleanup() {
  docker rm -f "$CONTAINER_NAME" >/dev/null 2>&1 || true
  rm -rf "$DOCKER_CONFIG_DIR"
}
trap cleanup EXIT

if [ ! -f "$SCHEMA_FILE" ]; then
  echo "Missing schema file: $SCHEMA_FILE" >&2
  exit 1
fi

docker run --rm -d \
  --name "$CONTAINER_NAME" \
  -e POSTGRES_PASSWORD=postgres \
  -e POSTGRES_DB=agent_workspace \
  "$POSTGRES_IMAGE" >/dev/null

for _ in $(seq 1 60); do
  if docker exec "$CONTAINER_NAME" pg_isready -U postgres -d agent_workspace >/dev/null 2>&1; then
    break
  fi
  sleep 1
done

docker exec "$CONTAINER_NAME" pg_isready -U postgres -d agent_workspace >/dev/null

docker cp "$SCHEMA_FILE" "$CONTAINER_NAME:/tmp/schema.sql"
docker exec "$CONTAINER_NAME" psql -v ON_ERROR_STOP=1 -U postgres -d agent_workspace -f /tmp/schema.sql >/dev/null

docker exec -i "$CONTAINER_NAME" psql -v ON_ERROR_STOP=1 -U postgres -d agent_workspace <<'SQL'
-- Core extensions exist.
select gen_random_uuid();

-- Enum types constrain state.
select 'queued'::task_status;
select 'running'::run_status;
select 'claim'::observation_kind;
select 'file'::artifact_kind;

-- Create a root run.
insert into agent_runs (agent_name, role, status, goal, summary)
values ('coordinator', 'orchestrator', 'running', 'Coordinate a multi-agent build', 'initializing')
returning id \gset

-- Create tasks with dependency metadata.
insert into tasks (run_id, title, status, owner, priority)
values (:'id', 'Design workspace schema', 'in_progress', 'architect', 10)
returning id as task_one_id \gset

insert into tasks (run_id, title, status, owner, priority, blocked_by)
values (:'id', 'Review schema', 'queued', 'reviewer', 5, array[:'task_one_id']::uuid[])
returning id as task_two_id \gset

-- Enforce task lease fields and update trigger.
update tasks
set lease_owner = 'worker-1', lease_expires_at = now() + interval '5 minutes'
where id = :'task_one_id';

select case when updated_at >= created_at then true else raise_exception('updated_at not maintained') end
from tasks where id = :'task_one_id';

-- Store observations, decisions, artifacts, and events.
insert into observations (run_id, task_id, kind, content, source, confidence)
values (:'id', :'task_one_id', 'claim', 'Schema supports task dependencies', 'test', 0.9);

insert into decisions (run_id, task_id, decision, rationale, alternatives)
values (:'id', :'task_one_id', 'Use typed status enums', 'Catches invalid states early', '["plain text statuses"]'::jsonb);

insert into artifacts (run_id, task_id, kind, path_or_url, content, metadata)
values (:'id', :'task_one_id', 'sql', 'schema/001_agent_workspace.sql', 'create table ...', '{"reviewed": true}'::jsonb);

insert into events (run_id, task_id, event_type, payload)
values (:'id', :'task_one_id', 'task.updated', '{"status": "in_progress"}'::jsonb);

-- Knowledge model: entities, sources, claims, and claim links.
insert into entities (entity_type, name, description, properties)
values ('project', 'ghost-agent-workspace', 'Prototype Ghost-backed agent workspace', '{"domain":"coordination"}'::jsonb)
returning id as entity_id \gset

insert into sources (source_type, uri, title, metadata)
values ('web', 'https://ghost.build/agents.txt', 'Ghost agents.txt', '{"retrieved_by":"test"}'::jsonb)
returning id as source_id \gset

insert into claims (entity_id, source_id, run_id, claim, confidence)
values (:'entity_id', :'source_id', :'id', 'Ghost exposes an MCP server for database operations', 0.8)
returning id as claim_id \gset

insert into claim_links (from_claim_id, to_claim_id, relation)
values (:'claim_id', :'claim_id', 'supports');

-- Views should expose useful operational data.
select * from active_tasks where id = :'task_one_id';
select * from run_summaries where id = :'id';
select * from knowledge_claims where claim_id = :'claim_id';

-- Invalid enum values must fail; catch expected error in PL/pgSQL.
do $$
begin
  begin
    insert into tasks (run_id, title, status) values (null, 'bad', 'not-a-status');
    raise exception 'invalid enum value unexpectedly inserted';
  exception when invalid_text_representation then
    null;
  end;
end $$;
SQL

echo "schema tests passed"
