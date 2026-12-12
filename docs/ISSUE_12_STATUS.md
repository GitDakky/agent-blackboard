# Paste on [GitDakky/agent-blackboard#12](https://github.com/GitDakky/agent-blackboard/issues/12)

**Timer run (github-1m-stars):** 2026-12-12T14:00:00Z — regenerate patch + link lint + distribution docs. Bot cannot comment on #12 (`addComment` denied) — @GitDakky paste this:

---

**Stars:** 0 (`GitDakky/agent-blackboard`) · **Rename:** `awesome-ai-coding` **not yet** (API 404) · **Gap:** 1,000,000 · **Goal:** not complete until ≥1M

**CG-Labs branch:** `cursor/agent-blackboard-ship-8fc6` — fresh `gitdakky-pivot.patch`, README additions (Roo Code, Goose, Sourcegraph Cody, Cline, OpenHands, Exa MCP), `docs/AWESOME_MCP_PR.md`, `docs/SHARE.md`, link check green.

**Ship (unchanged):**

```bash
git clone https://github.com/GitDakky/agent-blackboard.git && cd agent-blackboard
curl -fsSL https://raw.githubusercontent.com/CG-Labs/agent-workspace-patterns/cursor/agent-blackboard-ship-8fc6/gitdakky-pivot.patch | git am
git push origin main
```

`cursor[bot]` push: **403** (expected). Reply **shipped** in Cursor when `main` matches the patch.

After push: rename → `awesome-ai-coding`, topics/description in `RENAME_AND_SHIP.md`, HN in `docs/SHARE.md`, awesome-mcp PR from `docs/AWESOME_MCP_PR.md`, triage per `ISSUE_TRIAGE_AFTER_SHIP.md`.