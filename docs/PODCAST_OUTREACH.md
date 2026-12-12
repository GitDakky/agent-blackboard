# Podcast outreach — Awesome AI Coding

**Refreshed:** 2026-12-12T20:20Z (timer `github-1m-stars`). Index: [`DISTRO_INDEX.md`](DISTRO_INDEX.md) · checklist: [`LAUNCH_CHECKLIST.md`](LAUNCH_CHECKLIST.md).

## Pre-flight

1. **GitHub About + topics** — [`GITHUB_ABOUT.md`](GITHUB_ABOUT.md) (API still shows *Postgres blackboard*; hosts will read the repo before booking you).
2. Pitch **utility** (curated install list + daily star metrics), not “help us hit 1M stars.”
3. **≥1 week** after Show HN or a major blog trilogy if the hook is the same story.
4. Disclose: you maintain the CC0 list; no paid sponsor read required.

## Show fit (MCP / agents / devtools)

| Angle | Who listens | Your hook |
|-------|-------------|-----------|
| **MCP in production** | IDE + agent builders | Official MCPs vs awesome-mcp mega-lists — **146** tools as a *migration checklist* |
| **Agent memory patterns** | LangGraph / multi-agent crowd | YAML entries for memory, rules, blackboards — not another framework tutorial |
| **Open-source curation** | Maintainer / indie dev podcasts | `entries.yaml` + `refresh-metrics.sh` — PRs replace Slack bookmarks |

Search guest booking pages for: `Model Context Protocol`, `Cursor`, `AI coding agents`, `developer tools newsletter`.

## Cold email / DM template (short)

**Subject:** Guest idea — CC0 “AI coding install list” maintained with daily GitHub metrics

Hi {{name}},

I maintain **Awesome AI Coding** — a single CC0 repo (**146** curated tools on `main`: Cursor, official MCPs, agent frameworks, rules/memory patterns). Source of truth is `data/entries.yaml`; README and leaderboard regenerate from GitHub stars daily.

I’d love a 20-minute segment on **what actually belongs on a fresh laptop in 2026** vs mega-indices, and how we accept PRs (one line + why it matters). Not a product pitch — the list is CC0.

Repo: https://github.com/GitDakky/agent-blackboard  
(Planned rename `awesome-ai-coding` — same stars.)

Happy to send 3 concrete picks aligned with your audience before recording.

— Dakky

## Talking points (swap per show)

1. **Problem:** Every new machine = re-discovering the same MCP configs and agent stack.
2. **List design:** Tight lens (*coding with agents*), complements [awesome-mcp-servers](https://github.com/punkpeye/awesome-mcp-servers).
3. **Ops:** `./scripts/refresh-metrics.sh`, daily workflow, `LEADERBOARD.md` movers.
4. **Contribution:** PR to `entries.yaml`; no paywall, no affiliate links.
5. **CTA:** Star = bookmark for the next migration; issue [#12](https://github.com/GitDakky/agent-blackboard/issues/12) for launch progress.

## Prep packet (attach if they ask)

- One-page: [`SHARE.md`](SHARE.md) HN comment block
- Newsletter issue outline: [`NEWSLETTER_SUBSTACK.md`](NEWSLETTER_SUBSTACK.md) (different channel; don’t read ad copy on air)
- Quora-style depth answers: [`QUORA.md`](QUORA.md)

## Do not

- Mass-blast the same pitch to ten shows in one day.
- Promise weekly list updates on air unless entry batches + metrics cron are sustainable.
- Book before About/description matches the README pitch.

## After recording

- Drop episode link on [issue #12](https://github.com/GitDakky/agent-blackboard/issues/12).
- One line in next [`ISSUE_12_STATUS.md`](ISSUE_12_STATUS.md) paste when stars move.
- **≥48h** before reposting the same URL on Dev.to/Medium/Hashnode if the episode page is the canonical story.