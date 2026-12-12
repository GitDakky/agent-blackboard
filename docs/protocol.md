# Protocol reference

Apply order: `001_agent_workspace.sql` then `002_agent_workspace_protocol.sql`.

## Runs

| Function | Purpose |
|----------|---------|
| `workspace_start_run(agent, role, goal, parent?, metadata?)` | Open a run; emits `run.started` |
| `workspace_finish_run(run_id, status, summary?, metadata?)` | Terminal status: `succeeded` / `failed` / `cancelled` |

## Tasks

| Function | Purpose |
|----------|---------|
| `workspace_create_task(run_id, title, desc?, owner?, priority?, blocked_by?, metadata?)` | Queue task; auto-`blocked` if dependencies exist |
| `workspace_claim_next_task(owner, lease_minutes?, run_id?)` | Highest priority, `SKIP LOCKED`, respects leases & deps |
| `workspace_complete_task(task_id, owner, summary?, metadata?)` | Completes and unblocks dependents |
| `workspace_block_task(task_id, reason, owner?)` | Sets blocked + blocker observation |

## Memory

| Function | Purpose |
|----------|---------|
| `workspace_record_observation(run_id, task_id, kind, content, source?, confidence?, metadata?)` | Typed observation |
| `workspace_record_decision(run_id, task_id, decision, rationale?, alternatives?)` | Decision log |
| `workspace_record_artifact(run_id, task_id, kind, path_or_url?, content?, metadata?)` | File/URL/diff/etc. |
| `workspace_upsert_claim(entity_type, entity_name, claim, …)` | Entity + source + claim |
| `workspace_search_knowledge(query, limit?)` | FTS over claims |

## Views

- `active_tasks` — open tasks with lease flag
- `run_summaries` — per-run counts
- `knowledge_claims` — claims joined to entities/sources