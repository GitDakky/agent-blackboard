# Launch playbook (including the “1M stars” goal)

This doc is the operating plan behind the joke. **Stars are not a git attribute** — they are distribution, timing, and trust. This repo is built to maximize all three.

## What “1,000,000 stars” actually requires

| Milestone | Rough star range | What it usually means |
|-----------|------------------|------------------------|
| Useful niche tool | 500–5k | Solves one pain; great README; HN/GitHub trending once |
| Category default | 5k–50k | Integrations, ecosystem, sustained releases |
| Household name | 50k–500k | Platform shift, massive community, years |
| Legend tier | 500k–1M+ | Cultural object + infrastructure (React, Linux distros, freeCodeCamp) |

**Agent Blackboard** is aiming at the **5k–50k** band as a realistic ceiling without a company behind it. The path to seven figures is **category creation + years + luck**, not a prettier badge.

## Phase 0 — Make the first 60 seconds perfect

- [ ] `docker compose up -d` works on Mac/Linux/Windows (WSL)
- [ ] `./scripts/demo.sh` prints a coherent story
- [ ] README hero + comparison table + copy-paste MCP config
- [ ] CI green on every PR
- [ ] Social preview image (`assets/banner.svg` + GitHub OG settings)

## Phase 1 — Launch week (target: 500–2,000 stars)

**Audience:** AI-native developers tired of context loss.

1. **Publish** public repo `agent-blackboard` (not “patterns”).
2. **Post** Show HN / Lobsters / r/LocalLLaMA with title like: *“Postgres blackboard for multi-agent coding (MCP, 30s Docker)”*.
3. **Short video** (60s): terminal demo only — compose up → demo.sh → Cursor MCP query.
4. **Thread** on X: problem → 3-bullet solution → GIF → link.
5. **Integrations PRs:** Cursor docs issue, Awesome MCP list, LangGraph example (thin wrapper).

**Do not:** fake star campaigns, purchase stars, or astroturf — GitHub nukes repos and reputations.

## Phase 2 — Retention (target: 2k–10k)

- Weekly **real** improvements: one integration per release (Windsurf, Claude Code, Codex).
- `examples/` for **multi-agent** scenarios (reviewer + implementer).
- Blog: *“Why we stopped storing agent memory in markdown”* — link protocol ADR.
- Conference talk: 20 minutes, live demo, no slides except architecture diagram.

## Phase 3 — Ecosystem (target: 10k–50k+)

- Optional hosted offering (Ghost partnership or “blackboard cloud”) — **only** if ops/security reviewed.
- Benchmark: coordination latency vs ad-hoc files.
- Certification: “Blackboard-compatible” for frameworks that emit `workspace_*` calls.

## Phase 4 — The absurd ceiling (1M)

To even approach seven figures you need **more than a repo**:

1. **Default install path** — e.g. `npx agent-blackboard init` or bundled in a major IDE.
2. **Millions of developers** hit the problem monthly (agents in every editor).
3. **Network effects** — shared templates, public blackboards, marketplace of runbooks.
4. **A decade** of maintenance credibility.

Treat **1M** as a **North Star metric**, not a sprint acceptance test.

## Metrics to track

| Metric | Tool |
|--------|------|
| Stars | GitHub repo insights |
| Clones / forks | GitHub insights |
| Demo success | Issue template: “demo.sh failed” rate |
| MCP installs | Survey / Discord |
| Contributors | `git shortlog -sn` |

## Checklist before asking anyone to star

- [ ] Secret scan clean (`python3 ../scripts/secret_scan.py` or gitleaks)
- [ ] Default password documented as **local dev only**
- [ ] SECURITY.md with disclosure contact
- [ ] Issues enabled + “good first issue” labels

---

**Current star count:** `./scripts/star-gap.sh GitDakky/agent-blackboard`

**Gap to 1,000,000:** `1000000 - STARS` — celebrate every order-of-magnitude.