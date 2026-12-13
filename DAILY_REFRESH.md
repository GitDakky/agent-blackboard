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
**14:40Z verification:** land [`ENTRY_BATCH_1440Z.md`](docs/ENTRY_BATCH_1440Z.md) + `refresh-metrics.sh` + `generate-readme.py` @ **`2026-12-13T14:39:59Z`** (land refresh; verify ticks **<30m** since `2026-12-13T14:24:10Z` skip) · **264** / **226** · **trends:** **25↑** / **2↓** / **193→** / **6 new** vs `2026-12-13T14:24:10Z`.

**11:40Z verification:** land [`ENTRY_BATCH_1140Z.md`](docs/ENTRY_BATCH_1140Z.md) + `refresh-metrics.sh` + `generate-readme.py` @ **`2026-12-13T11:49:02Z`** (>30m since `2026-12-13T11:12:13Z`) · **246** / **208** · **trends:** **37↑** / **4↓** / **159→** / **8 new** vs `2026-12-13T11:12:13Z`.

**11:10Z verification:** `refresh-metrics.sh` + `generate-readme.py` @ **`2026-12-13T11:12:13Z`** (>28m since `2026-12-13T10:42:22Z`) · **240** / **200** · **trends:** **33↑** / **5↓** / **162→** / **0 new** vs `2026-12-13T10:42:22Z` · **no** `entries.yaml` land (< **11:40Z**).

**10:40Z verification:** land [`ENTRY_BATCH_1040Z.md`](docs/ENTRY_BATCH_1040Z.md) + `refresh-metrics.sh` + `generate-readme.py` @ **`2026-12-13T10:42:22Z`** (>18m since `2026-12-13T10:22:12Z`) · **240** / **200** · **trends:** **27↑** / **3↓** / **164→** / **6 new** vs `2026-12-13T10:22:12Z`.

**10:20Z verification:** `refresh-metrics.sh` + `generate-readme.py` @ **`2026-12-13T10:22:12Z`** (>38m since `2026-12-13T09:42:35Z`) · **234** / **194** · **trends:** **33↑** / **3↓** / **158→** / **0 new** vs `2026-12-13T09:42:35Z` · **no** `entries.yaml` land (< **10:40Z**).

**09:40Z verification:** land [`ENTRY_BATCH_0940Z.md`](docs/ENTRY_BATCH_0940Z.md) + `refresh-metrics.sh` + `generate-readme.py` @ **`2026-12-13T09:42:35Z`** (>28m since `2026-12-13T09:12:02Z`) · **234** / **194** · **trends:** **32↑** / **8↓** / **148→** / **6 new** vs `2026-12-13T09:12:02Z`.

**09:10Z verification:** `refresh-metrics.sh` + `generate-readme.py` @ **`2026-12-13T09:12:02Z`** (>28m since `2026-12-13T08:42:19Z`) · **228** / **188** · **trends:** **32↑** / **1↓** / **155→** / **0 new** vs `2026-12-13T08:42:19Z` · **no** `entries.yaml` land (< **09:40Z**).

**08:10Z verification:** `refresh-metrics.sh` + `generate-readme.py` @ **`2026-12-13T08:12:09Z`** (>28m since `2026-12-13T07:42:15Z`) · **222** / **182** · **trends:** **33↑** / **5↓** / **144→** / **0 new** vs `2026-12-13T07:42:15Z` · **no** `entries.yaml` land (< **08:40Z**).

**07:10Z verification:** `refresh-metrics.sh` + `generate-readme.py` @ **`2026-12-13T07:12:01Z`** (>28m since `2026-12-13T06:42:19Z`) · **216** / **176** · **trends:** **28↑** / **8↓** / **140→** vs `2026-12-13T06:42:19Z` · **no** `entries.yaml` land (< **07:40Z**).


**06:25Z fix (workflow **451200114**):** API confirmed `.github/workflows/daily-metrics.yml` on **`main`** (cron `15 6 * * *` = **06:15 UTC**, `workflow_dispatch`, `permissions: contents: write`) — **0** runs before fix because the workflow referenced **`cli/cli-action@v2`**, which **does not exist** on GitHub (404), and **`refresh-metrics.sh`** calls `gh api` without **`GH_TOKEN`** on the runner. Repair: drop the bogus action (use preinstalled `gh`), set `GH_TOKEN: ${{ github.token }}` on the refresh step. **Next scheduled run:** **2026-12-14 06:15 UTC**. Manual metrics @ **`2026-12-13T06:22:24Z`** remain valid until cron succeeds.

**06:20Z verification:** Cron **did not run** — **0** `Daily metrics` runs after **06:15 UTC** · manual `refresh-metrics.sh` + `generate-readme.py` · ENTRY_BATCH land **06:40Z** unchanged.

| Check | State |
|-------|--------|
| **2026-12-13** cron | **06:15 UTC** — **missed** (0 runs; workflow broken — see fix above) |
| **Next cron** | **2026-12-14 06:15 UTC** after workflow fix on `main` |
| Latest `data/metrics.json` stamp | `2026-12-13T14:24:10Z` (timer **14:20Z**) |
| Latest snapshot file | `data/metrics/snapshots/2026-12-13.json` |
| `2026-12-12.json` snapshot | Retained for day-over-day trends |
| Manual refresh spacing | Refreshed `2026-12-13T14:24:10Z` @ timer **14:20Z** · skip dup until ~**14:54Z** (**<30m**) |
| Owner early run | GitHub **Actions → Daily metrics → Run workflow** (`workflow_dispatch` on `main`) |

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
