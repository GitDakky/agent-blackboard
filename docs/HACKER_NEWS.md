# Hacker News launch copy (draft)

**Title (pick one):**

- Show HN: Agent Blackboard – Postgres shared memory for AI coding agents (Docker + MCP)
- Show HN: Stop losing agent context – SQL blackboard with task queue and provenance

**Post URL:** `https://github.com/GitDakky/agent-blackboard`

**First comment (post immediately):**

Hi HN — I kept hitting the same wall: multiple agent sessions (or workers) with no durable shared state except markdown notes and bloated chat context.

Agent Blackboard is a Postgres schema + small SQL protocol (`workspace_*` functions):

- task queue with leases (`SKIP LOCKED`) and dependencies
- observations / decisions / artifacts
- provenance-backed claims + full-text search
- append-only event log

`docker compose up -d` then `./scripts/demo.sh`. Wire Cursor via the official Postgres MCP package (config in `examples/cursor-mcp.json`).

Not a secrets store; not a vector DB replacement — a coordination blackboard.

MIT licensed. Would love feedback on what would make this a default install for your agent setup.