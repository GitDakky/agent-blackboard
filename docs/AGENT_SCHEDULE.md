# Agent & automation cadence

**Owner directive (2026-12-13):** stop high-frequency cloud automation on this repo. One **daily** content refresh only.

## STOP (effective immediately)

| Automation | Previous cadence | Status |
|------------|------------------|--------|
| Cloud timer **`github-1m-stars`** | ~every **10 minutes** | **STOP** — parent subscription **`sub_396accbe`** must be **unsubscribed** (not visible on content subagents) |
| Cloud timer **`agent-blackboard-daily-content`** | N/A | **DO NOT CREATE** — GitHub Actions is the sole scheduler for metrics/README |
| **`ENTRY_BATCH_*` lands** | ~hourly append to `data/entries.yaml` | **STOP** — pending batches marked **PAUSED**; no more hourly entry commits |

Cloud agents must **not** run `refresh-metrics.sh` / `generate-readme.py` on a 10-minute or hourly loop. **Do not** push `entries.yaml` on a batch schedule.

## Daily content refresh (sole automated write path)

| What | When (GMT/UTC) | How |
|------|----------------|-----|
| Star counts, trends, `README.md`, `LEADERBOARD.md` | **06:15 UTC** daily | [`.github/workflows/daily-metrics.yml`](../.github/workflows/daily-metrics.yml) cron `15 6 * * *` |
| Link check on push | Every push to `main` | [`.github/workflows/links.yml`](../.github/workflows/links.yml) — must stay **green** |

Manual fallback: **Actions → Daily metrics → Run workflow** (`workflow_dispatch`).

Details: [`DAILY_REFRESH.md`](../DAILY_REFRESH.md).

## Human / PR path for new entries

1. Edit `data/entries.yaml` (or open a PR) with `added: YYYY-MM-DD`.
2. Wait for the next **06:15 UTC** Action **or** run scripts locally per `DAILY_REFRESH.md`.
3. Links CI must pass before merge.

Paused batch YAML in `docs/ENTRY_BATCH_*.md` may be revived **one batch at a time** via PR after owner approval — not via timer.

## Dedicated agent: stars & reach only

Growth work (About/topics, rename checklist, distro copy, awesome-list PR prep, issue triage, star tracking) runs on a **separate** cloud agent — see [`STARS_AND_REACH_AGENT.md`](STARS_AND_REACH_AGENT.md).

That agent **must not** commit to `data/entries.yaml` on a schedule.