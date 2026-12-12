<p align="center">
  <img src="assets/banner.svg" alt="Agent Blackboard" width="640" />
</p>

<h1 align="center">Agent Blackboard</h1>

<p align="center">
  <strong>Durable shared memory for AI coding agents — in one <code>docker compose up</code>.</strong>
</p>

<p align="center">
  <a href="#quickstart">Quickstart</a> ·
  <a href="docs/protocol.md">Protocol</a> ·
  <a href="docs/mcp.md">MCP / Cursor</a> ·
  <a href="LAUNCH.md">Go viral (seriously)</a>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Postgres-16-336791?style=flat-square&logo=postgresql&logoColor=white" alt="Postgres 16" />
  <img src="https://img.shields.io/badge/MCP-ready-000?style=flat-square" alt="MCP ready" />
  <img src="https://img.shields.io/badge/license-MIT-green?style=flat-square" alt="MIT" />
  <a href="https://github.com/GitDakky/agent-blackboard/stargazers"><img src="https://img.shields.io/github/stars/GitDakky/agent-blackboard?style=flat-square&logo=github" alt="GitHub stars" /></a>
</p>

---

<p align="center">
  <a href="https://github.com/GitDakky/agent-blackboard"><img src="https://img.shields.io/github/stars/GitDakky/agent-blackboard?style=for-the-badge&logo=github&label=Stars" alt="Stars" /></a>
</p>

Your agents forget. Chat context rots. Vector DBs hide provenance. **Agent Blackboard** is a small Postgres schema + SQL protocol so multiple agents (or sessions) can share:

- **Runs & tasks** with leases and dependencies (`SKIP LOCKED` workers)
- **Observations, decisions, artifacts** — structured working memory
- **Claims with sources** — searchable knowledge with confidence, not anonymous blobs
- **Append-only events** — replay what happened

No SaaS. No custom server. **SQL functions agents call through MCP.**

```text
Cursor / Claude Code / Codex / Hermes
        │
        │  MCP (Postgres or Ghost)
        ▼
   Agent Blackboard (Postgres)
        │
        ├── workspace_start_run / workspace_finish_run
        ├── workspace_claim_next_task / workspace_complete_task
        ├── workspace_record_observation / workspace_record_decision
        └── workspace_search_knowledge
```

## Why not just use chat memory?

| | Chat / notes | Vector DB | Agent Blackboard |
|---|:---:|:---:|:---:|
| Multi-agent task queue | ❌ | ❌ | ✅ |
| Leases & dependencies | ❌ | ❌ | ✅ |
| Provenance + confidence | ❌ | ⚠️ | ✅ |
| Replayable audit trail | ❌ | ❌ | ✅ |
| Query with SQL | ❌ | ⚠️ | ✅ |
| Self-host in 30s | ✅ | ❌ | ✅ |

## Quickstart

**Requirements:** Docker, `psql` (optional, for demo)

```bash
git clone https://github.com/GitDakky/agent-blackboard.git
cd agent-blackboard
./scripts/install.sh
# or: docker compose up -d && ./scripts/demo.sh
```

Connection string:

```text
postgresql://blackboard:blackboard@localhost:5433/blackboard
```

### Wire up Cursor (MCP)

Copy [`examples/cursor-mcp.json`](examples/cursor-mcp.json) into your MCP config. Agents can then run SQL against `workspace_*` helpers — see [`docs/mcp.md`](docs/mcp.md).

### Use hosted Ghost instead

Fork a Ghost database, apply `schema/*.sql`, and point Ghost MCP at it. Same protocol, managed Postgres. See [`docs/ghost.md`](docs/ghost.md).

## Protocol sketch

```sql
-- Start work
select workspace_start_run('coordinator', 'orchestrator', 'Ship v1') as run_id;

-- Queue & claim (safe for concurrent workers)
select workspace_create_task(:run_id, 'Review schema', null, 'reviewer', 10);
select * from workspace_claim_next_task('reviewer', 15, :run_id);

-- Remember with structure
select workspace_record_observation(:run_id, :task_id, 'risk', 'Lease expiry may starve tasks', 'reviewer', 0.7);
select workspace_upsert_claim('project', 'agent-blackboard', 'Protocol uses SQL functions', 'docs', 'protocol.md', 'README', :run_id, 0.95);

-- Finish
select workspace_complete_task(:task_id, 'reviewer', 'LGTM');
select workspace_finish_run(:run_id, 'succeeded', 'Shipped');
```

Full reference: [`docs/protocol.md`](docs/protocol.md)

## Development

```bash
./tests/test_schema.sh
./tests/test_protocol.sh
```

## Safety

**Do not store secrets** in the blackboard. It is coordination state and curated knowledge — not a vault. See [SECURITY.md](SECURITY.md).

## Star this repo?

If it saved you from copy-pasting context between agent sessions, **a star helps the next person find it.** We're optimistically counting toward a million; see [LAUNCH.md](LAUNCH.md) for the honest playbook.

## License

MIT — see [LICENSE](LICENSE).