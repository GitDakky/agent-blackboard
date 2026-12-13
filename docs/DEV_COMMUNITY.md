# Dev.to community — Awesome AI Coding (discussion draft)

**Refreshed:** 2026-12-13T08:50Z (timer `github-1m-stars`) · **228** tools · **188** tracked repos · metrics `2026-12-13T08:42:19Z`. Long article: [`DEVTO.md`](DEVTO.md) · index: [`DISTRO_INDEX.md`](DISTRO_INDEX.md) · short copy: [`SHARE.md`](SHARE.md).

## Pre-flight

- Fix GitHub **About** per [`GITHUB_ABOUT.md`](GITHUB_ABOUT.md) before posting (Dev.to previews pull GitHub og:image + description).
- Use **discussion-style** posts here (`#discuss`, `#opensource`, `#mcp`) — not a duplicate of the long-form draft in [`DEVTO.md`](DEVTO.md).
- **Spacing:** **≥24h** after identical hook on HN, Reddit, or BetaList ([`BETA_LIST.md`](BETA_LIST.md)); **≥48h** before publishing the full Dev.to article if this post links the repo directly (or publish article first with canonical, then discuss in comments).

## When to use this vs [`DEVTO.md`](DEVTO.md)

| Format | Doc | Purpose |
|--------|-----|---------|
| Short discussion / question | **This file** | Invite stack feedback, MCP gaps, PR norms |
| Published article | [`DEVTO.md`](DEVTO.md) | Canonical story + tags + cover image |

## Post A — `#discuss` (recommended first)

**Title:** `What's on your "reinstall every laptop" list for AI coding in 2026?`

**Tags (Dev.to UI):** `discuss`, `opensource`, `ai`, `mcp`, `cursor`

**Body:**

```markdown
I'm maintaining **Awesome AI Coding** — a CC0 install-order list (editors, official MCPs, OSS agents, memory/rules) with daily star metrics and an open `data/entries.yaml`.

**228** rows today across **188** tracked GitHub repos. Not trying to replace [awesome-mcp-servers](https://github.com/punkpeye/awesome-mcp-servers); more "what I actually wire up on day one."

Repo: https://github.com/GitDakky/agent-blackboard (renaming to `awesome-ai-coding` — same stars)

**Question:** what would you add or drop from a fresh-laptop AI dev stack? One tool + one sentence why — I merge good PRs weekly.

Contributing norms: [`CONTRIBUTING.md`](https://github.com/GitDakky/agent-blackboard/blob/main/CONTRIBUTING.md)
```

## Post B — `#opensource` (optional, ≥1 week later)

**Title:** `Open YAML + generated README for a daily-refreshed AI coding bookmark list`

**Body (short):**

```markdown
Disclosure: I maintain this repo.

Instead of hand-editing a giant README, the list lives in `data/entries.yaml`; `scripts/refresh-metrics.sh` pulls GitHub stars and regenerates README + [`LEADERBOARD.md`](https://github.com/GitDakky/agent-blackboard/blob/main/LEADERBOARD.md).

CC0 · PRs = one line + why it matters · no paid placements.

https://github.com/GitDakky/agent-blackboard
```

## Engagement rules

- Reply to comments in-thread; link to specific categories in the README when someone names a gap.
- If a thread asks for a long write-up, point to the upcoming [`DEVTO.md`](DEVTO.md) article — do not paste the full article body in the discussion.
- One discussion post per week max unless a distinct question (e.g. MCP vs agents-only).

## Do not

- Ask readers to brigade GitHub stars.
- Post link-only `#watercooler` spam.
- Cross-post the same title to Medium/Hashnode the same day without canonical planning ([`MEDIUM.md`](MEDIUM.md), [`HASHNODE.md`](HASHNODE.md)).

## After posting

- Add the Dev.to discussion URL to [`ISSUE_12_STATUS.md`](ISSUE_12_STATUS.md) when live.
- If traction is good, schedule the full article per [`DEVTO.md`](DEVTO.md) with `canonical_url` set once.