# Dedicated cloud agent — stars & reach

**Repo:** [GitDakky/agent-blackboard](https://github.com/GitDakky/agent-blackboard)  
**Scope:** distribution and repo presentation only — **not** hourly/daily `entries.yaml` churn.

## Launch (Cursor Cloud Agent / Task)

There is no `agent.config.ts` in this repo; use a **Cloud Agent** (or Task) on **`GitDakky/agent-blackboard`** `main` with a prompt like:

> You are the **stars-and-reach** agent for GitDakky/agent-blackboard. Follow `docs/AGENT_SCHEDULE.md`: **no** `subscribe_timer` for content, **no** `ENTRY_BATCH_*` lands, **no** scheduled `entries.yaml` commits. Daily metrics are **06:15 UTC** via GitHub Actions only.
>
> Your job: (1) `RENAME_AND_SHIP.md` — queue owner UI steps (About, topics, Discussions, rename); (2) prep `docs/AWESOME_*_PR.md` and `docs/SHARE.md` / HN copy — **owner approval before any external post or PR**; (3) update `docs/STARS_HISTORY.md` and `./scripts/star-gap.sh` after owner confirms actions; (4) triage the 14 open issues — propose closes/supersedes per `#12` / `ISSUE_TRIAGE_AFTER_SHIP.md`; (5) keep `CLOUD_PUSH_STATUS.md` lean (no 10-minute tick logs).
>
> Writes to `main` only via GitHub MCP `push_files`. Never PATCH GitHub About/topics via API if integration returns **403** — document paste blocks for @GitDakky.

**Suggested agent name:** `agent-blackboard-stars-reach`

**Active cloud agent (2026-12-13):** [Stars reach dedicated agent](https://cursor.com/agents/bc-f65e0ce7-2338-5b0c-bb34-046ab36aedd0) (`bc-f65e0ce7`) — point at repo **GitDakky/agent-blackboard** if not already.

**Agent SDK `deploy_agent`:** not used — no Agent SDK project in-repo.

## Initial 5-step plan (first session)

1. Read open issues (#1–#14); draft a triage table (close/supersede/keep) anchored on **#12** canonical ship.
2. Consolidate owner-approval queue: About description + topics (`docs/GITHUB_ABOUT.md`), rename (`RENAME_AND_SHIP.md`), enable Discussions (`docs/ENABLE_DISCUSSIONS.md`).
3. Refresh awesome-list PR bodies in `docs/AWESOME_*_PR.md` against current entry counts — **do not open PRs** until owner says go.
4. Prepare one HN / share variant from `docs/SHARE.md` + `docs/HACKER_NEWS.md` — **queued only**.
5. Append a single dated line to `docs/STARS_HISTORY.md` after verifying stars via `gh api` / MCP.

## Out of scope

- Landing `ENTRY_BATCH_1540Z`, `ENTRY_BATCH_1640Z`, or future hourly batches
- 10-minute `github-1m-stars` timer or any `subscribe_timer` on content refresh
- Replacing the **06:15 UTC** GitHub Action with cloud timers