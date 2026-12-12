# GitHub About field (fix description mismatch)

**Why this matters:** `README.md` is **Awesome AI Coding**, but the repo **About** line may still say *“Durable shared Postgres memory…”* from the old Agent Blackboard purpose. Search, stars, and HN clicks use the About text — not the README title.

The cloud agent **cannot** `PATCH` repo metadata (integration token returns **403**). Owner must paste the fields below in the UI (**~30 seconds**).

## Settings → General

| Field | Paste this |
|-------|------------|
| **Repository name** (optional, stars preserved) | `awesome-ai-coding` |
| **Description** | `Curated, daily-refreshed AI coding tools — assistants, agents, MCP, memory, and rules. Star to bookmark.` |
| **Website** (optional) | leave empty or `https://github.com/GitDakky/agent-blackboard#readme` until rename |

## Topics

Add (comma-separated in UI):

`awesome` `awesome-list` `cursor` `mcp` `mcp-servers` `ai-agents` `llm` `copilot` `coding-agents` `model-context-protocol`

## Social preview (1280×640)

**Settings → General → Social preview → Upload an image**

Minimum viable art:

- Background: dark purple → indigo gradient
- Title: **Awesome AI Coding**
- Subtitle: *MCP · Cursor · Agents · Daily star trends*
- Optional: screenshot of the README leaderboard table

Until you upload custom art, GitHub may show a generic card — fixing **Description** still helps more than a perfect banner.

## Verify

```bash
gh api repos/GitDakky/agent-blackboard --jq '.description'
# expect the Curated… line above, not Postgres/MCP Docker copy
curl -fsSL https://raw.githubusercontent.com/GitDakky/agent-blackboard/main/README.md | head -8
# expect "Awesome AI Coding" H1
```

**Launch order:** fix About + topics → optional rename → [SHARE.md](SHARE.md) HN → [AWESOME_MCP_PR.md](AWESOME_MCP_PR.md).
