# Rename & replace (star objective > old repo purpose)

> **Status @ 2026-12-13:** **Awesome AI Coding** is live on `main` (**264** tools). **Still owner:** GitHub **About/description**, **topics**, optional rename to `awesome-ai-coding`. **7-day reach plan:** [`STARS_REACH_PLAN.md`](STARS_REACH_PLAN.md).

Goal: **1,000,000 GitHub stars**. Content is fungible; distribution is not.

## On GitHub.com (2 minutes)

1. **Settings → General → Repository name** → `awesome-ai-coding` (stars stay on the repo).
2. **Description:** `Curated, daily-refreshed AI coding tools — assistants, agents, MCP, memory, and rules. Star to bookmark.`  
   *(Matches README; fixes mismatch where About still shows old Postgres blackboard copy — details in [`docs/GITHUB_ABOUT.md`](docs/GITHUB_ABOUT.md).)*
3. **Topics:** `awesome`, `awesome-list`, `cursor`, `mcp`, `ai-agents`, `llm`, `copilot`
4. **Social preview:** upload any 1280×640 banner (purple gradient + title is fine).

## Replace `main` — done

The pivot patch is already on `main`. Historical one-liner (for a fresh clone only if `main` were ever reset):

```bash
git clone https://github.com/GitDakky/agent-blackboard.git && cd agent-blackboard
curl -fsSL https://raw.githubusercontent.com/CG-Labs/agent-workspace-patterns/cursor/agent-blackboard-ship-8fc6/gitdakky-pivot.patch | git am
git push origin main
```

Full doc: [STAR_SHIP.md](https://github.com/CG-Labs/agent-workspace-patterns/blob/cursor/agent-blackboard-ship-8fc6/STAR_SHIP.md) on CG-Labs.

**Issue cleanup:** see [`ISSUE_TRIAGE_AFTER_SHIP.md`](ISSUE_TRIAGE_AFTER_SHIP.md) and [`STARS_REACH_PLAN.md`](STARS_REACH_PLAN.md#issue-triage--14-open-owner-closes-bot-gets-403).

## Launch (same week)

1. **HN:** [docs/SHARE.md](docs/SHARE.md) — title + first comment (**owner approval**)
2. PR to [punkpeye/awesome-mcp-servers](https://github.com/punkpeye/awesome-mcp-servers) — [`docs/AWESOME_MCP_PR.md`](docs/AWESOME_MCP_PR.md)
3. `./scripts/star-gap.sh GitDakky/awesome-ai-coding` after rename