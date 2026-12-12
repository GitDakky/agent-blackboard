# Rename & replace (star objective > old repo purpose)

Goal: **1,000,000 GitHub stars**. Content is fungible; distribution is not.

## On GitHub.com (2 minutes)

1. **Settings → General → Repository name** → `awesome-ai-coding` (stars stay on the repo).
2. **Description:** `Curated, daily-refreshed AI coding tools — assistants, agents, MCP, memory, and rules. Star to bookmark.`  
   *(Matches README; fixes mismatch where About still shows old Postgres blackboard copy — details in [`docs/GITHUB_ABOUT.md`](docs/GITHUB_ABOUT.md).)*
3. **Topics:** `awesome`, `awesome-list`, `cursor`, `mcp`, `ai-agents`, `llm`, `copilot`
4. **Social preview:** upload any 1280×640 banner (purple gradient + title is fine).

## Replace `main` (one command)

From your machine (cloud bot cannot push to GitDakky):

```bash
git clone https://github.com/GitDakky/agent-blackboard.git && cd agent-blackboard
curl -fsSL https://raw.githubusercontent.com/CG-Labs/agent-workspace-patterns/cursor/agent-blackboard-ship-8fc6/gitdakky-pivot.patch | git am
git push origin main
```

Full doc: [STAR_SHIP.md](https://github.com/CG-Labs/agent-workspace-patterns/blob/cursor/agent-blackboard-ship-8fc6/STAR_SHIP.md) on CG-Labs.

Optional: close obsolete blackboard issues (#1–#3) or leave them; stars are unaffected.

## Launch (same week)

1. **HN:** [docs/SHARE.md](docs/SHARE.md) — title + first comment
2. PR to [punkpeye/awesome-mcp-servers](https://github.com/punkpeye/awesome-mcp-servers) linking this list as “companion / editors”
3. `./scripts/star-gap.sh GitDakky/awesome-ai-coding` after rename
