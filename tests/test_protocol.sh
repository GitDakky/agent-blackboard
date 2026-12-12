#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CONTAINER_NAME="ghost-agent-protocol-test-$$"
POSTGRES_IMAGE="postgres:16-alpine"
DOCKER_CONFIG_DIR="$(mktemp -d)"
printf '{}\n' > "$DOCKER_CONFIG_DIR/config.json"
export DOCKER_CONFIG="$DOCKER_CONFIG_DIR"

cleanup() {
  docker rm -f "$CONTAINER_NAME" >/dev/null 2>&1 || true
  rm -rf "$DOCKER_CONFIG_DIR"
}
trap cleanup EXIT

docker run --rm -d \
  --name "$CONTAINER_NAME" \
  -e POSTGRES_PASSWORD=*** \
  -e POSTGRES_DB=agent_workspace \
  "$POSTGRES_IMAGE" >/dev/null

for _ in $(seq 1 60); do
  if docker exec "$CONTAINER_NAME" pg_isready -U postgres -d agent_workspace >/dev/null 2>&1; then
    break
  fi
  sleep 1
done

docker exec "$CONTAINER_NAME" pg_isready -U postgres -d agent_workspace >/dev/null

docker exec "$CONTAINER_NAME" mkdir -p /tmp/schema /tmp/tests
docker cp "$ROOT_DIR/schema/001_agent_workspace.sql" "$CONTAINER_NAME:/tmp/schema/001_agent_workspace.sql"
docker cp "$ROOT_DIR/schema/002_agent_workspace_protocol.sql" "$CONTAINER_NAME:/tmp/schema/002_agent_workspace_protocol.sql"
docker cp "$ROOT_DIR/tests/test_protocol.sql" "$CONTAINER_NAME:/tmp/tests/test_protocol.sql"
docker exec "$CONTAINER_NAME" psql -v ON_ERROR_STOP=1 -U postgres -d agent_workspace -f /tmp/tests/test_protocol.sql

echo "protocol tests passed"
