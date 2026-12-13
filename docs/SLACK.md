# Slack — Awesome AI Coding (paste draft)

**Refreshed:** 2026-12-13T04:50Z (timer `github-1m-stars`) · **204** tools (**164** tracked repos) · metrics `2026-12-13T04:42:05Z`. Checklist: [`LAUNCH_CHECKLIST.md`](LAUNCH_CHECKLIST.md) · index: [`DISTRO_INDEX.md`](DISTRO_INDEX.md) · short copy: [`SHARE.md`](SHARE.md).

## Pre-flight

- Fix GitHub **About** per [`GITHUB_ABOUT.md`](GITHUB_ABOUT.md) before posting in large workspaces (API description is still the old *agent-blackboard* pitch — kills click-through from unfurls).
- Post in **one** relevant channel per workspace; read `#rules` / self-promo guidelines and use `#show-and-tell` when available.
- **≥24h** after identical long copy on Reddit, HN, LinkedIn, or Dev.to [`DEV_COMMUNITY.md`](DEV_COMMUNITY.md).
- Never ask coworkers or community members to brigade stars.

## Where to share (pick 1–2, not all)

| Community style | Channel notes |
|-----------------|---------------|
| Company AI guild / platform eng | Internal enablement angle; link README + MCP section |
| Cursor / Claude community Slacks (if member) | Cursor + MCP install list |
| OSS maintainer workspaces | CC0 catalog + `entries.yaml` PR path |
| Local AI / LLM ops Slacks | Open metrics + daily leaderboard |
| Your own workspace | `#general` only if culture allows; prefer `#random` or `#projects` |

Do not cold-DM strangers; ask a moderator in `#meta` when unsure.

## Message (copy-paste)

**Short (recommended):**

> **Awesome AI Coding** — one CC0 bookmark for AI dev in 2026: Cursor/Claude/Copilot, official MCPs, OSS agents, memory/rules. **204** tools in `entries.yaml`, daily star leaderboard, PRs = one line + why.
>
> Complements awesome-mcp — more “what I actually install on a fresh laptop.”
>
> https://github.com/GitDakky/agent-blackboard  
> *(Renaming to `awesome-ai-coding` — same repo, stars preserved.)*

**Long (only if channel welcomes paragraphs):**

> I kept rebuilding the same AI coding stack on every machine migrate, so I turned the install list into a repo:
>
> - **204** curated tools in `entries.yaml` (**164** GitHub repos tracked for stars)
> - README + [`LEADERBOARD.md`](https://github.com/GitDakky/agent-blackboard/blob/main/LEADERBOARD.md) regen from GitHub stars daily
> - CC0 — star = bookmark, PRs welcome
>
> https://github.com/GitDakky/agent-blackboard

## Channel etiquette

- One message + optional screenshot (README header or leaderboard).
- Use threads for follow-ups; do not @channel unless the workspace runs explicit “demo day” posts.
- If asked “how is this different from X?” — link [`SHARE.md`](SHARE.md).

## Do not

- @here / @channel in quiet or work-focused spaces.
- Post the same block to `#general` and `#random` in one day.
- Promise cadence you will not ship.

## After post

- Paste workspace + channel name on [issue #12](https://github.com/GitDakky/agent-blackboard/issues/12).
- Run `./scripts/star-gap.sh GitDakky/agent-blackboard` when checking progress.