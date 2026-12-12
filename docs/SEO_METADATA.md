# SEO & discovery metadata — Awesome AI Coding

**Updated:** 2026-12-12T21:50Z · Timer `github-1m-stars`

Paste-ready strings so **GitHub search**, **awesome-list PRs**, and **social cards** match the README — not the legacy *Postgres blackboard* About line.

**Blocker:** owner must set **Description + topics** in Settings ([`GITHUB_ABOUT.md`](GITHUB_ABOUT.md)); integration `PATCH` returns **403**.

## Canonical identity

| Field | Current slug | Post-rename slug (same repo ID, same stars) |
|-------|----------------|-----------------------------------------------|
| Owner | `GitDakky` | unchanged |
| Repository | `agent-blackboard` | `awesome-ai-coding` |
| Primary URL | `https://github.com/GitDakky/agent-blackboard` | `https://github.com/GitDakky/awesome-ai-coding` |
| Raw README | `…/agent-blackboard/main/README.md` | `…/awesome-ai-coding/main/README.md` |

## GitHub About (copy exactly)

| Field | Value |
|-------|--------|
| **Description** | `Curated, daily-refreshed AI coding tools — assistants, agents, MCP, memory, and rules. Star to bookmark.` |
| **Website** | leave empty until rename, then `https://github.com/GitDakky/awesome-ai-coding#readme` |
| **Topics** | `awesome` `awesome-list` `cursor` `mcp` `mcp-servers` `ai-agents` `llm` `copilot` `coding-agents` `model-context-protocol` `artificial-intelligence` `developer-tools` |

## Search & SERP snippets

| Use | Text |
|-----|------|
| **Title (≤60 chars)** | Awesome AI Coding — MCP, Cursor & agent tools |
| **Meta description (≤160 chars)** | Daily-refreshed CC0 list: IDEs, official MCP servers, OSS coding agents, frameworks, memory & rules — star to bookmark your 2026 stack. |
| **One-liner (HN / bios)** | The install list I wish existed: AI coding assistants, MCP, and agents with daily GitHub star trends. |
| **Long pitch (README / PH)** | Not another static blog roundup — `data/entries.yaml` drives a temporal README with **Added** dates, daily star refresh, and [`LEADERBOARD.md`](../LEADERBOARD.md). Companion to [awesome-mcp-servers](https://github.com/punkpeye/awesome-mcp-servers), focused on *what you actually install* for AI-assisted shipping. |

## Keywords (natural; do not spam)

`awesome ai coding` · `cursor mcp` · `coding agents` · `claude code` · `github copilot agent` · `model context protocol` · `ai agent framework` · `llm developer tools` · `awesome list 2026`

## Badge URLs (README shields)

Until rename, star count badge must use the **live slug**:

```html
<img src="https://img.shields.io/github/stars/GitDakky/agent-blackboard?style=for-the-badge&logo=github&label=Stars" alt="Live stars (unchanged after rename to awesome-ai-coding)" />
```

After rename, swap only the slug in that URL (count does not reset):

```html
<img src="https://img.shields.io/github/stars/GitDakky/awesome-ai-coding?style=for-the-badge&logo=github&label=Stars" alt="Live stars" />
```

Optional slug hint badge (cosmetic; does not affect stars):

```html
<img src="https://img.shields.io/badge/next%20slug-awesome--ai--coding-24292e?style=for-the-badge&logo=github" alt="Planned GitHub rename" />
```

## Open Graph / social preview (manual upload)

**Settings → General → Social preview** (1280×640):

- **Headline:** Awesome AI Coding
- **Subhead:** MCP · Cursor · Agents · Daily star trends
- **Footer:** 161+ tools · CC0 · github.com/GitDakky/…

## Verify after owner paste

```bash
gh api repos/GitDakky/agent-blackboard --jq '{description:.description,topics:.topics,stargazers:.stargazers_count}'
curl -fsSL https://api.github.com/search/repositories?q=awesome+ai+coding+user:GitDakky | jq '.items[0].full_name'
```

**Launch order:** About + topics → optional rename → update badge slug → [SHARE.md](SHARE.md) Show HN → [AWESOME_MCP_PR.md](AWESOME_MCP_PR.md).
