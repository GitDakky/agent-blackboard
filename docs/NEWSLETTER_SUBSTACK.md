# Newsletter / Substack — Awesome AI Coding (draft issue)

**Refreshed:** 2026-12-13T05:20Z (timer `github-1m-stars`) · **204** tools · **164** tracked repos · metrics `2026-12-13T05:12:00Z` (**28↑** / **3↓** / **127→**). Checklist: [`LAUNCH_CHECKLIST.md`](LAUNCH_CHECKLIST.md) · social short copy: [`SHARE.md`](SHARE.md).

## When to send

- **After** GitHub About + topics match [`GITHUB_ABOUT.md`](GITHUB_ABOUT.md) (subscribers clicking from email will see wrong repo text otherwise).
- Best: **weekday morning** US ET, not the same hour as Show HN launch.
- Optional: monthly “leaderboard movers” once daily metrics cron has 7+ days of snapshots.

## Subject lines (A/B)

- `The AI coding install list I regenerate from GitHub stars`
- `204 tools I actually bookmark for Cursor, MCP, and agents (CC0)`
- `Stop reinstalling your AI dev stack from memory`

## Issue outline

### 1. Intro (problem)

Every new machine: same dance — Cursor, MCP configs, agent frameworks, memory patterns. Bookmarks scattered across stars, docs, and tribal knowledge.

### 2. What shipped

**Awesome AI Coding** on GitHub — one CC0 repo:

- Source of truth: `data/entries.yaml` (PR = one line + why it matters).
- `scripts/refresh-metrics.sh` + `generate-readme.py` → README tables + [`LEADERBOARD.md`](https://github.com/GitDakky/agent-blackboard/blob/main/LEADERBOARD.md).
- Daily workflow: `.github/workflows/daily-metrics.yml` (06:15 UTC).
- **Not** a replacement for [awesome-mcp-servers](https://github.com/punkpeye/awesome-mcp-servers) — tighter lens: *coding with agents in 2026*.

**Link (canonical until rename):**  
https://github.com/GitDakky/agent-blackboard  
*(Renaming to `awesome-ai-coding` — stars stay on the same repository.)*

### 3. Three picks from the list (example — swap weekly)

| Tool | Why it’s on the list |
|------|----------------------|
| **Context7** | Up-to-date library docs in the agent loop |
| **Playwright MCP** | Real browser automation from the IDE |
| **Grok Bot (xAI)** | Personal agents section — example of vendor bots in the stack |

### 4. How to contribute

- Open PR: edit `data/entries.yaml`, run `./scripts/refresh-metrics.sh` if you have `gh` locally (or let maintainers regen).
- See [`CONTRIBUTING.md`](https://github.com/GitDakky/agent-blackboard/blob/main/CONTRIBUTING.md).

### 5. CTA

Star = bookmark for the next migration. No paid pitch — list is CC0.

**Secondary links (paste-ready elsewhere):** [`HACKER_NEWS.md`](HACKER_NEWS.md) · [`AWESOME_MCP_PR.md`](AWESOME_MCP_PR.md)

## Substack settings

- **Tags:** software, developer tools, AI, open source
- **Paywall:** free issue (growth / list-building)
- **Cross-post:** optionally shorten to Dev.to [`DEVTO.md`](DEVTO.md) — wait **≥48h** if using different canonical URL

## Do not

- Promise weekly sends until metrics cron + entry batches are sustainable.
- Embed “please star us” as the only CTA — lead with utility.

## After publish

- Drop Substack URL on [issue #12](https://github.com/GitDakky/agent-blackboard/issues/12).
- Add one line to next [`ISSUE_12_STATUS.md`](ISSUE_12_STATUS.md) paste when stars move.