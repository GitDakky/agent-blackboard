# Smithery — MCP registry listing (Awesome AI Coding)

**Refreshed:** 2026-12-13T04:20Z (timer `github-1m-stars`) · **198** tools · **158** tracked repos · metrics `2026-12-13T04:11:42Z`. Index: [`DISTRO_INDEX.md`](DISTRO_INDEX.md) · checklist: [`LAUNCH_CHECKLIST.md`](LAUNCH_CHECKLIST.md) · README mega-list beside Glama.

## Pre-flight

1. **GitHub About + topics** — [`GITHUB_ABOUT.md`](GITHUB_ABOUT.md) (Smithery cards link to your repo; fix description/topics first).
2. This repository is a **CC0 curated install list**, not a published Smithery **server package** — register **upstream MCP servers** you use, with this repo as optional **documentation / discovery** link in README or profile.
3. **After** About fix; **≥24h** after duplicate Show HN hook; **≥1h** after Glama listing work the same day (avoid registry spam).
4. Browse: [smithery.ai](https://smithery.ai) — use Smithery’s current “Publish” / connect flow (UI changes; one server at a time).

## What to publish (per MCP server)

Choose one server from [`data/entries.yaml`](../data/entries.yaml) whose upstream repo you can represent (Playwright, GitHub official MCP, Firecrawl, Exa, etc.).

| Field | Suggested value |
|-------|-----------------|
| **Name** | Upstream MCP official name |
| **Transport** | stdio / HTTP per upstream docs |
| **Summary** | Upstream one-liner + “Indexed in **Awesome AI Coding** (**198** tools, CC0).” |
| **Repository** | Upstream MCP GitHub URL (required) |
| **Install / config** | Copy from upstream + Smithery CLI hints if listed |
| **Discovery link** | `https://github.com/GitDakky/agent-blackboard` — *companion checklist, not the server binary* |

## Profile / org blurb (optional)

> Maintainer of **[Awesome AI Coding](https://github.com/GitDakky/agent-blackboard)** — daily-refreshed CC0 list of AI coding tools, MCPs, agents, and rules (`entries.yaml` + star [`LEADERBOARD.md`](https://github.com/GitDakky/agent-blackboard/blob/main/LEADERBOARD.md)). Smithery for install; our repo for *what to install together* in 2026.

## Batch strategy

1. Publish **one** flagship MCP (e.g. `@modelcontextprotocol/server-github` or Playwright MCP).
2. Add Smithery badge or link **once** in README mega-lists (already names Smithery; optionally add your published server URL).
3. Do not publish ten servers in one hour from the same account.

## Do not

- Register **agent-blackboard** as an MCP server unless you ship a documented `stdio` entry point (it is an **index**).
- Duplicate the same server on Glama and Smithery in the same 10-minute window.
- Paste Smithery links on HN/Reddit the same hour as Show HN.

## After live listing

- Drop the public Smithery server URL on [issue #12](https://github.com/GitDakky/agent-blackboard/issues/12).
- One line in the next [`ISSUE_12_STATUS.md`](ISSUE_12_STATUS.md) when stars move.

## Verify

```bash
gh api repos/GitDakky/agent-blackboard --jq '{stars:.stargazers_count,description:.description}'
```