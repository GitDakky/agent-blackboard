# AGENTS.md — Agent Blackboard

Instructions for AI coding agents working in this repository.

## Project purpose

Postgres schema (`schema/001_*.sql`) plus SQL protocol helpers (`schema/002_*.sql`) for multi-agent coordination. No application server.

## Commands

```bash
docker compose up -d          # local Postgres on :5433
./scripts/demo.sh             # protocol walkthrough
./tests/test_schema.sh        # schema smoke (Docker)
./tests/test_protocol.sh      # integration test (Docker)
```

## Conventions

- Agents should call **`workspace_*` functions**, not ad-hoc inserts into core tables (except migrations).
- Never commit secrets; default compose credentials are **dev-only**.
- Keep README quickstart accurate when changing ports or env vars.

## Extension points

- `examples/` — MCP and orchestrator snippets
- `docs/protocol.md` — function reference (keep in sync with SQL)

## What not to do

- Do not store API keys, tokens, or PII in blackboard tables.
- Do not add heavy application frameworks to this repo; stay SQL-first.