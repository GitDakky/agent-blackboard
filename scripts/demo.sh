#!/usr/bin/env bash
# End-to-end demo: start a run, queue tasks, claim, record memory, search knowledge.
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
export PGPASSWORD="${PGPASSWORD:-blackboard}"
PGHOST="${PGHOST:-localhost}"
PGPORT="${PGPORT:-5433}"
PGUSER="${PGUSER:-blackboard}"
PGDATABASE="${PGDATABASE:-blackboard}"

psql_cmd() {
  psql -h "$PGHOST" -p "$PGPORT" -U "$PGUSER" -d "$PGDATABASE" -v ON_ERROR_STOP=1 "$@"
}

echo "→ Agent Blackboard demo (${PGHOST}:${PGPORT}/${PGDATABASE})"
echo ""

psql_cmd -f "$ROOT_DIR/scripts/demo.sql"

echo ""
echo "✓ Demo complete. Try: select * from run_summaries order by started_at desc limit 3;"