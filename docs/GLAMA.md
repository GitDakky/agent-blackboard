# Glama MCP directory — Awesome AI Coding (listing draft)

**Refreshed:** 2026-12-13T04:20Z (timer `github-1m-stars`) · **198** tools · **158** tracked repos · metrics `2026-12-13T04:11:42Z`. Index: [`DISTRO_INDEX.md`](DISTRO_INDEX.md) · checklist: [`LAUNCH_CHECKLIST.md`](LAUNCH_CHECKLIST.md) · MCP mega-list context in README.

## Pre-flight

1. **GitHub About + topics** — [`GITHUB_ABOUT.md`](GITHUB_ABOUT.md) (Glama listings deep-link to your repo; fix description/topics first).
2. This repository is a **CC0 curated install list**, not a standalone `stdio` MCP binary — submit **individual MCP servers** you maintain or use heavily, with this repo as the **documentation / companion** link where allowed.
3. **After** About fix; **≥24h** after duplicate Show HN / newsletter copy with the same hook.
4. Browse: [glama.ai/mcp/servers](https://glama.ai/mcp/servers) — follow Glama’s current “Add server” / claim flow (UI changes; do not script spam).

## What to submit (per MCP server)

Pick one high-traffic server from [`data/entries.yaml`](../data/entries.yaml) you can honestly represent (official GitHub MCP, Playwright, Context7, Postgres stack, etc.).

| Field | Suggested value |
|-------|-----------------|
| **Server name** | (Official name from the upstream MCP repo) |
| **Type** | MCP server (stdio / HTTP per upstream) |
| **Category** | Developer tools · Coding agents · (upstream category) |
| **One-liner** | Upstream one-liner + “Also indexed in **Awesome AI Coding** (`entries.yaml`, **198** tools).” |
| **Repository** | Upstream MCP repo URL (required) |
| **Companion / docs** | `https://github.com/GitDakky/agent-blackboard` — *curated CC0 list + star leaderboard, not a replacement server* |
| **Tags** | `mcp`, `cursor`, `coding-agent`, `awesome-list` |

## Long description (paste for companion link field)

> **[Awesome AI Coding](https://github.com/GitDakky/agent-blackboard)** is a CC0 checklist for AI-assisted development in 2026: Cursor/Claude/Copilot, official MCPs, agent frameworks, rules, and memory patterns.
>
> Source of truth: `data/entries.yaml` — PRs add one line + why it matters. [`LEADERBOARD.md`](https://github.com/GitDakky/agent-blackboard/blob/main/LEADERBOARD.md) refreshes from GitHub stars (workflow 06:15 UTC).
>
> Use this list to discover MCPs; use Glama for install/config details per server. Complements [awesome-mcp-servers](https://github.com/punkpeye/awesome-mcp-servers) with a tighter *coding-with-agents* lens.

## Batch strategy (optional, over days)

1. Submit **one** flagship MCP you use daily (e.g. GitHub or Playwright) — link companion list once.
2. On merge / live listing, add a single README line under mega-lists pointing to your Glama URL (no duplicate paragraph on every entry).
3. When contributors open PRs for new MCPs, remind them to add Glama only if they maintain that server.

## Do not

- List this repo as an MCP **server** unless you ship a documented `stdio` entry point (it is an **index**).
- Submit ten servers in one hour from the same IP/account.
- Paste Glama links on HN/Reddit the same hour as Show HN.

## After listing

- Drop the public Glama server URL on [issue #12](https://github.com/GitDakky/agent-blackboard/issues/12).
- One line in the next [`ISSUE_12_STATUS.md`](ISSUE_12_STATUS.md) paste when stars move.