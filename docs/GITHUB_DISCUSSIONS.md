# GitHub Discussions — Awesome AI Coding (paste draft)

**Refreshed:** 2026-12-13T10:50Z (timer `github-1m-stars`) · **240** tools · **200** tracked repos · metrics `2026-12-13T10:42:22Z`. Checklist: [`LAUNCH_CHECKLIST.md`](LAUNCH_CHECKLIST.md) · index: [`DISTRO_INDEX.md`](DISTRO_INDEX.md) · short copy: [`SHARE.md`](SHARE.md).

## Pre-flight

- Fix GitHub **About + topics** per [`GITHUB_ABOUT.md`](GITHUB_ABOUT.md) before driving traffic (API description still *agent-blackboard* / `topics: []`).
- **Enable Discussions** — **Settings → General → Features → Discussions** (repo currently shows `has_discussions: false` in API). Pick **Ideas + Q&A + Show and tell** categories.
- Use **your repo's** Discussions for updates and tool debates — do not spam unrelated org repos.
- **≥24h** after identical long pitch on Reddit, HN, or Dev.to.

## Seed categories (after enable)

| Category | First post idea |
|----------|-----------------|
| **Announcements** | Pin: "Awesome AI Coding — how this list works (`entries.yaml`, daily metrics)" |
| **Q&A** | "What's missing for your Cursor/MCP laptop install?" |
| **Show and tell** | "PR that added a tool you use" — link the merged diff |
| **Ideas** | "Rename to `awesome-ai-coding` — topic suggestions" |

## Announcement (pin after About fix)

**Title:** `Awesome AI Coding — curated AI dev tools list (star = bookmark)`

**Body:**

> This repo is a **CC0 install list** for AI coding in 2026 — Cursor/Claude/Copilot, official MCPs, OSS agents, memory/rules — not a mega-list dump.
>
> - **240** tools in [`data/entries.yaml`](https://github.com/GitDakky/agent-blackboard/blob/main/data/entries.yaml) (**200** tracked repos)
> - README + [`LEADERBOARD.md`](https://github.com/GitDakky/agent-blackboard/blob/main/LEADERBOARD.md) refresh from GitHub stars (workflow 06:15 UTC)
> - PRs = one line + why it matters; no paid placement
>
> **Contributing:** [`CONTRIBUTING.md`](https://github.com/GitDakky/agent-blackboard/blob/main/CONTRIBUTING.md)  
> **Launch checklist:** [`docs/LAUNCH_CHECKLIST.md`](https://github.com/GitDakky/agent-blackboard/blob/main/docs/LAUNCH_CHECKLIST.md)
>
> Renaming to `awesome-ai-coding` when ready — same repo, stars preserved.

## Cross-post elsewhere (one paragraph)

Use when another repo's Discussion rules allow "resource" posts:

> Maintainer of a curated **Awesome AI Coding** bookmark (MCP + agents + IDE copilots). Open YAML + daily star leaderboard — complements awesome-mcp for "what I install on a fresh laptop."  
> https://github.com/GitDakky/agent-blackboard

Link to **your** Discussion thread, not a duplicate essay.

## Do not

- Open duplicate announcement threads every timer tick.
- Ask people to brigade stars in exchange for mentions.
- Paste the full README into Discussions (link + 3 bullets).

## After post

- Paste Discussion URL on [issue #12](https://github.com/GitDakky/agent-blackboard/issues/12).
- `./scripts/star-gap.sh GitDakky/agent-blackboard` when tracking progress.
