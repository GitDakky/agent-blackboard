#!/usr/bin/env bash
# Local install: clone optional, then start blackboard.
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

if ! command -v docker >/dev/null 2>&1; then
  echo "Docker is required. Install Docker Desktop, then re-run." >&2
  exit 1
fi

docker compose up -d
echo "Waiting for Postgres..."
for _ in $(seq 1 60); do
  if docker compose exec -T blackboard pg_isready -U blackboard -d blackboard >/dev/null 2>&1; then
    break
  fi
  sleep 1
done

echo ""
echo "Agent Blackboard is up."
echo "  postgresql://blackboard:blackboard@127.0.0.1:5433/blackboard"
echo ""
echo "Next:"
echo "  ./scripts/demo.sh"
echo "  See examples/cursor-mcp.json for Cursor MCP"