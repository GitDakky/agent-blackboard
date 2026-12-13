# Daily refresh

This list is **temporal**: every tool has an **`added`** date, and GitHub **star counts** (plus ↑→↓ **trends**) are refreshed **once per day**.

## Source of truth

| File | Role |
|------|------|
| [`data/entries.yaml`](data/entries.yaml) | Canonical entries — names, categories, links, `github` slug (if any), `added: YYYY-MM-DD` |
| [`data/metrics.json`](data/metrics.json) | Latest star counts keyed by entry `id` |
| [`data/metrics/snapshots/YYYY-MM-DD.json`](data/metrics/snapshots/) | Historical snapshots for day-over-day trends |

Generated (do not hand-edit):

- [`README.md`](README.md) — category tables: **Name \| Stars \| Added \| Trend \| Link**
- [`LEADERBOARD.md`](LEADERBOARD.md) — OSS projects ranked by stars

**Entry count:** use `len(entries)` in YAML (`python3 -c "import yaml; print(len(yaml.safe_load(open('data/entries.yaml'))['entries']))"`). Do **not** `grep -c '^  - id:'` on the file — that also counts category `id` rows (off by +10).

## Run locally

```bash
# Requires GitHub CLI (`gh auth login`) for star counts
chmod +x scripts/refresh-metrics.sh scripts/lint-links.sh
./scripts/refresh-metrics.sh
python3 scripts/generate-readme.py
./scripts/lint-links.sh
```

## Automation

The workflow [`.github/workflows/daily-metrics.yml`](.github/workflows/daily-metrics.yml) runs on a **cron** schedule (**06:15 UTC** daily), executes the scripts above, and opens a commit on `main` when metrics change.

### UTC day verification (timer `github-1m-stars`)

**06:20Z verification:** After **06:15 UTC** `daily-metrics.yml` runs, confirm `data/metrics.json` `generatedAt` advanced (or workflow noop) · snapshot `data/metrics/snapshots/2026-12-13.json` matches · README/**210** entries unchanged until **06:40Z** [`ENTRY_BATCH_0640Z.md`](docs/ENTRY_BATCH_0640Z.md) land · stars via `gh api repos/GitDakky/agent-blackboard --jq .stargazers_count` (expect **1** until distro).



| Check | State |
|-------|--------|
| **2026-12-13** cron | **06:15 UTC** ~**15m** after timer @ **06:00Z** — verify fired on next **`github-1m-stars` @ 06:20Z** (`daily-metrics.yml`) |
| Latest `data/metrics.json` stamp | `2026-12-13T05:42:32Z` |
| Latest snapshot file | `data/metrics/snapshots/2026-12-13.json` |
| `2026-12-12.json` snapshot | Retained for day-over-day trends |
| Manual refresh spacing | Refreshed **05:42:32Z** @ timer **05:40Z** · skip dup until ~**06:12Z** (**<30m** rule; timer @ **06:00Z**) · **06:20Z** check: confirm **06:15 UTC** cron commit + snapshot stamp |
| Owner early run | **Actions → Daily metrics → Run workflow** (`workflow_dispatch`) |

## Adding an entry

1. Append to `data/entries.yaml` with **`added: <today UTC>`**.
2. Set `github: owner/repo` when the primary OSS repo exists (enables stars + leaderboard).
3. Run refresh + generate (or wait for the daily Action).
4. Open a PR; link check must pass.

## Trend arrows

| Symbol | Meaning |
|--------|---------|
| `new` | No prior snapshot for this repo |
| `↑` | More stars than previous snapshot |
| `→` | Unchanged |
| `↓` | Fewer stars than previous snapshot |
| `—` | Not a GitHub-tracked entry |

Commercial and web-only assistants show **—** for stars by design.
