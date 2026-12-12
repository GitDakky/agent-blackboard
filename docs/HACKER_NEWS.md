# Show HN — Awesome AI Coding (paste-ready)

**Refreshed:** 2026-12-12T16:30Z (timer `github-1m-stars`). Companion: short copy in [`SHARE.md`](SHARE.md) · master checklist [`LAUNCH_CHECKLIST.md`](LAUNCH_CHECKLIST.md).

## Pre-flight (do not post until done)

1. **GitHub About + topics** — API must **not** still say *Postgres blackboard*; paste [`GITHUB_ABOUT.md`](GITHUB_ABOUT.md) in repo Settings.
2. **README loads** — `curl -fsSL https://raw.githubusercontent.com/GitDakky/agent-blackboard/main/README.md | head` shows **Awesome AI Coding**.
3. **Optional rename** — Settings → `awesome-ai-coding`; update HN URL below (stars stay on the same repo).

## Submission

| Field | Value |
|--------|--------|
| **Type** | Show HN |
| **Title** | `Show HN: Awesome AI Coding – curated MCP, Cursor, and agent tools (CC0)` |
| **URL** | `https://github.com/GitDakky/awesome-ai-coding` (or `…/agent-blackboard` until rename) |

**Do not** put “please star” in the title. **Do not** coordinate upvotes or cross-post identical essays everywhere at once.

## First comment (post within ~60s of the link)

> I kept re-installing the same AI dev stack on every laptop, so I turned it into one CC0 README: editors (Cursor, Claude Code, Copilot…), official MCPs (GitHub, Playwright, Context7, Figma…), agent frameworks, memory/rules patterns, and review bots.
>
> Every row has an **Added** date; GitHub star counts refresh daily ([`LEADERBOARD.md`](https://github.com/GitDakky/agent-blackboard/blob/main/LEADERBOARD.md)). Source of truth is `data/entries.yaml` — README is generated, not hand-edited.
>
> This is **not** a replacement for [awesome-mcp-servers](https://github.com/punkpeye/awesome-mcp-servers) — more “what do I actually install for AI coding in 2026.”
>
> PRs welcome (one line + why it matters). Happy to add anything you rely on that’s missing.

## If HN asks “why another awesome list?”

> Punkpeye’s list is comprehensive MCP inventory. I wanted a *developer install order*: which IDE, which official MCPs, which OSS agents (Aider, Cline, OpenHands…), and which frameworks — with daily star trends so dead links surface. CC0; trademarks belong to owners.

## If HN asks about the repo name

> Repo is still `agent-blackboard` from an earlier Postgres coordination experiment (one row in the list). Renaming to `awesome-ai-coding` this week — same repo ID, stars preserved. README title already matches the list purpose.

## Timing

- **Best:** Tuesday–Thursday, morning US Eastern (after 9am ET, before west coast lunch).
- **Avoid:** Major Apple/Google keynotes, US holidays, late Friday dumps.

## After post (30 min)

- [ ] Paste [`ISSUE_12_STATUS.md`](ISSUE_12_STATUS.md) on [agent-blackboard#12](https://github.com/GitDakky/agent-blackboard/issues/12).
- [ ] Reply to thoughtful HN comments with specifics (link to category anchor in README).
- [ ] Optional: one Reddit thread (r/cursor or r/LocalLLaMA) — link only, no duplicate wall of text.
- [ ] Track stars: `./scripts/star-gap.sh GitDakky/agent-blackboard` (or `…/awesome-ai-coding` post-rename).

## Awesome-list PRs (same week, after About fix)

| Target | Doc |
|--------|-----|
| awesome-mcp-servers | [`AWESOME_MCP_PR.md`](AWESOME_MCP_PR.md) |
| awesome-cursorrules | [`AWESOME_CURSORRULES_PR.md`](AWESOME_CURSORRULES_PR.md) |
| awesome-ai-agents | [`AWESOME_AGENTIC_PR.md`](AWESOME_AGENTIC_PR.md) |

Goal context: **1,000,000** stars — distribution and trust signals (About text, HN, awesome PRs) matter more than adding rows without pause.