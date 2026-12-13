# Stars & Reach — 7-day plan

**Agent:** dedicated Stars & Reach · **Updated:** 2026-12-13T15:15Z  
**Repo:** [GitDakky/agent-blackboard](https://github.com/GitDakky/agent-blackboard) (target slug: `awesome-ai-coding`)  
**North star:** **1,000,000** GitHub stars — distribution beats catalog growth.

| Signal | Value |
|--------|------:|
| **Stars** | 1 |
| **Forks** | 0 |
| **Gap** | 999,999 |
| **List size** | 264 tools (**226** tracked OSS) |
| **Metrics** | `2026-12-13T14:39:59Z` |
| **`main` SHA** | `bd7cea1` |
| **Links CI** | [success @ `8b522aa`](https://github.com/GitDakky/agent-blackboard/actions/runs/49125556101) |
| **About (API)** | Still *Postgres blackboard* — **owner must fix** ([`docs/GITHUB_ABOUT.md`](docs/GITHUB_ABOUT.md)) |
| **Topics** | `[]` |
| **Content timer** | **STOPPED** — no hourly `ENTRY_BATCH` / `entries.yaml` unless owner re-enables |

**Public face:** [`RENAME_AND_SHIP.md`](RENAME_AND_SHIP.md) · **Blockers:** [`docs/LAUNCH_BLOCKERS.md`](docs/LAUNCH_BLOCKERS.md) · **Triage:** [`ISSUE_TRIAGE_AFTER_SHIP.md`](ISSUE_TRIAGE_AFTER_SHIP.md)

---

## Executive summary

`main` already runs **Awesome AI Coding** (CC0 list, daily metrics, green link CI). Growth is blocked by **trust signals**, not README length: GitHub About still shows the old blackboard pitch, topics are empty, and **14 open issues** confuse visitors. This week: fix About (+ optional rename), **batch-close stale issues**, open **three awesome-list PRs** (owner approval), then **Show HN** and spaced social — all copy is queued in-repo; **nothing publishes without owner OK**.

---

## Phase 0 — Owner UI (Day 1 · ~5 minutes)

**Do this before any external post or awesome PR.**

| # | Action | Doc |
|---|--------|-----|
| 1 | Paste description + topics on GitHub Settings → General | [`docs/GITHUB_ABOUT.md`](docs/GITHUB_ABOUT.md) |
| 2 | Optional social preview 1280×640 | same |
| 3 | Verify: `gh api repos/GitDakky/agent-blackboard --jq '{description:.description,topics:.topics,stars:.stargazers_count}'` |

**Optional same day:** rename → `awesome-ai-coding` ([`RENAME_AND_SHIP.md`](RENAME_AND_SHIP.md)); stars and issues stay.

---

## Issue triage — 14 open (owner closes; bot gets 403)

Pivot is **live**; most issues reference pre-ship blackboard work or duplicate checklists.

| Issue | Title (short) | Recommended action | When |
|------:|---------------|-------------------|------|
| [#1](https://github.com/GitDakky/agent-blackboard/issues/1) | Windsurf MCP example | **Close** — N/A for awesome-list repo | After triage pass |
| [#2](https://github.com/GitDakky/agent-blackboard/issues/2) | Windows/WSL doc | **Close** — same | After triage pass |
| [#3](https://github.com/GitDakky/agent-blackboard/issues/3) | LangGraph example | **Close** — same | After triage pass |
| [#4](https://github.com/GitDakky/agent-blackboard/issues/4) | Awesome MCP listings | **Keep open** until punkpeye PR merged | Day 3–4 |
| [#5](https://github.com/GitDakky/agent-blackboard/issues/5) | Cloud agent push | **Close** or keep — automation optional; push works from owner | Anytime |
| [#6](https://github.com/GitDakky/agent-blackboard/issues/6) | Star tracker / wrong patch | **Close** — superseded by list on `main` | Day 1 |
| [#7](https://github.com/GitDakky/agent-blackboard/issues/7) | SHIP pivot | **Close** — duplicate of #12 | Day 1 |
| [#8](https://github.com/GitDakky/agent-blackboard/issues/8) | STAR_SHIP A or B | **Close** — Option A only | Day 1 |
| [#9](https://github.com/GitDakky/agent-blackboard/issues/9) | Blackboard patch evidence | **Close** — Option A chosen | Day 1 |
| [#10](https://github.com/GitDakky/agent-blackboard/issues/10) | List CI + editors | **Close** — Links CI green, list shipped | Day 1–2 |
| [#11](https://github.com/GitDakky/agent-blackboard/issues/11) | Docker tests | **Close** — markdown-only list | Day 1 |
| [#12](https://github.com/GitDakky/agent-blackboard/issues/12) | **Canonical north-star** | **Keep open** — paste status from [`docs/ISSUE_12_STATUS.md`](docs/ISSUE_12_STATUS.md) | Daily |
| [#13](https://github.com/GitDakky/agent-blackboard/issues/13) | Confirm Option A | **Close** — duplicate of #12 | Day 1 |
| [#14](https://github.com/GitDakky/agent-blackboard/issues/14) | Close #6–#8 | **Close** after #6–#8 closed | Day 1 |

**Target after cleanup:** **2 open** — #4 (listings) + #12 (goal tracker).

---

## Awesome-list PRs — prepared, not opened (owner approval)

Open **one PR per day** only **after Phase 0** green. Full paste in each file.

| Day | PR | Paste doc | Issue link |
|-----|-----|-----------|------------|
| 3 | [punkpeye/awesome-mcp-servers](https://github.com/punkpeye/awesome-mcp-servers) | [`docs/AWESOME_MCP_PR.md`](docs/AWESOME_MCP_PR.md) | #4 |
| 4 | [PatrickJS/awesome-cursorrules](https://github.com/PatrickJS/awesome-cursorrules) | [`docs/AWESOME_CURSORRULES_PR.md`](docs/AWESOME_CURSORRULES_PR.md) | #4 |
| 5 | [e2b-dev/awesome-ai-agents](https://github.com/e2b-dev/awesome-ai-agents) | [`docs/AWESOME_AGENTIC_PR.md`](docs/AWESOME_AGENTIC_PR.md) | #4 |
| 8+ | [sindresorhus/awesome](https://github.com/sindresorhus/awesome) | [`docs/AWESOME_README_PR.md`](docs/AWESOME_README_PR.md) | wait for ~100+ stars |

**Owner checklist per PR:** skim diff → open PR → comment “merged tracking on GitDakky#4” → do not open the next until the prior is submitted or intentionally skipped.

---

## 7-day calendar (2026-12-13 → 2026-12-19)

| Day | Date | Owner / agent focus | Publish? |
|-----|------|---------------------|----------|
| **1** | Sat 12-13 | Phase 0 About + topics; close #1–#3,#6–#11,#13,#14; keep #4,#12 | No |
| **2** | Sun 12-14 | Optional rename `awesome-ai-coding`; enable Discussions? ([`docs/ENABLE_DISCUSSIONS.md`](docs/ENABLE_DISCUSSIONS.md)); re-run `./scripts/lint-links.sh` locally | No |
| **3** | Mon 12-15 | **Approve** → open awesome-mcp-servers PR | No |
| **4** | Tue 12-16 | **Approve** → awesome-cursorrules PR; **prep HN** ([`docs/HACKER_NEWS.md`](docs/HACKER_NEWS.md)) | No |
| **5** | Wed 12-17 | **Approve** → awesome-ai-agents PR; **Approve** → **Show HN** ([`docs/SHARE.md`](docs/SHARE.md)) Tue–Thu window | **HN only if approved** |
| **6** | Thu 12-18 | **Approve** → one Reddit sub ([`docs/REDDIT.md`](docs/REDDIT.md)) *or* Dev.to ([`docs/DEVTO.md`](docs/DEVTO.md)) — ≥24h after HN | If approved |
| **7** | Fri 12-19 | **Approve** → LinkedIn + X ([`docs/LINKEDIN.md`](docs/LINKEDIN.md), [`docs/X_TWITTER.md`](docs/X_TWITTER.md)); log stars in [`docs/STARS_HISTORY.md`](docs/STARS_HISTORY.md) | If approved |

**Not this week (queue only):** Product Hunt ([`docs/PRODUCT_HUNT.md`](docs/PRODUCT_HUNT.md)), Lobsters ([`docs/LOBSTERS.md`](docs/LOBSTERS.md)), PH/HN same day, sindresorhus/awesome until traction.

---

## Queued drafts (do not publish without owner “go”)

### Hacker News (primary)

- **Title:** `Show HN: Awesome AI Coding – 264 curated MCP, Cursor, and agent tools (CC0)`
- **URL:** `https://github.com/GitDakky/awesome-ai-coding` (or `agent-blackboard` until rename)
- **First comment:** [`docs/SHARE.md`](docs/SHARE.md) § Hacker News
- **Pre-flight:** [`docs/HACKER_NEWS.md`](docs/HACKER_NEWS.md)

### Social (spaced ≥24h)

| Channel | Doc | Notes |
|---------|-----|-------|
| X / Twitter | [`docs/X_TWITTER.md`](docs/X_TWITTER.md) | Thread hook + leaderboard link |
| LinkedIn | [`docs/LINKEDIN.md`](docs/LINKEDIN.md) | Professional tone |
| Bluesky | [`docs/BSKY.md`](docs/BSKY.md) | Short link + one-liner |
| Mastodon | [`docs/MASTODON.md`](docs/MASTODON.md) | `#ai #mcp #cursor` |
| Reddit | [`docs/REDDIT.md`](docs/REDDIT.md) | **One** subreddit per wave |

Full index: [`docs/DISTRO_INDEX.md`](docs/DISTRO_INDEX.md).

---

## Daily star tracking

**Policy:** at most **one** new row per UTC day in [`docs/STARS_HISTORY.md`](docs/STARS_HISTORY.md) while the content timer is stopped.

```bash
./scripts/star-gap.sh GitDakky/agent-blackboard
gh api repos/GitDakky/agent-blackboard --jq '{stars:.stargazers_count,forks:.forks_count}'
```

- If **stars increase** → append row + short win on [#12](https://github.com/GitDakky/agent-blackboard/issues/12).
- If **unchanged** → optional single end-of-day row with lever notes (not every hourly tick).

---

## Agent constraints (this run)

| Rule | Status |
|------|--------|
| No `entries.yaml` / `ENTRY_BATCH` commits | **Honored** (timer stopped @ `bd7cea1`) |
| Max 2 doc commits this agent | **This file + face/triage docs** |
| Links CI green after push | **Verify** on new `main` SHA |
| No HN/social/PR publish | **Queued only** |

---

## Success metrics (week 1)

| Metric | Stretch | Minimum |
|--------|--------:|--------:|
| GitHub stars | 25+ | 5+ |
| Awesome PRs opened | 3 | 1 |
| About matches README | yes | yes |
| Open issues | 2 | ≤5 |
| Show HN posted | 1 (approved) | 0 (if Phase 0 slips) |

---

## References

- [`RENAME_AND_SHIP.md`](RENAME_AND_SHIP.md) — rename + About checklist  
- [`docs/LAUNCH_CHECKLIST.md`](docs/LAUNCH_CHECKLIST.md) — master launch  
- [`LEADERBOARD.md`](LEADERBOARD.md) — trending OSS in the list  
- [`CONTRIBUTING.md`](CONTRIBUTING.md) — PR guidelines for contributors  