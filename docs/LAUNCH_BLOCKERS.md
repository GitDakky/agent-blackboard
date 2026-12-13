# Launch blockers — owner UI + first PRs (unblock distribution)

**Updated:** 2026-12-13T14:20Z · Timer `github-1m-stars` · **258** / **220** on `main` @ **`478c1ef`** · stars **1** · gap **999,999** · About/topics still owner-blocked (`topics: []`) · next land [`ENTRY_BATCH_1440Z.md`](ENTRY_BATCH_1440Z.md) **14:40Z** (**≥14:38Z**)

Everything below is **human UI** or **paste-ready PRs**. The cloud agent cannot `PATCH` repo metadata (integration token → **403**). Distribution (HN, awesome lists, social) should wait until Phase 0 is green.

**Verify API state:**

```bash
gh api repos/GitDakky/agent-blackboard --jq '{description:.description,topics:.topics,stars:.stargazers_count}'
# Today: Postgres blackboard description, topics: [] — WRONG for Awesome AI Coding README
```

---

## Phase 0 — About + topics (~30 seconds)

| Step | Action |
|------|--------|
| 1 | Open **Settings → General** on [GitDakky/agent-blackboard](https://github.com/GitDakky/agent-blackboard) |
| 2 | **Description** → paste from [`GITHUB_ABOUT.md`](GITHUB_ABOUT.md) |
| 3 | **Topics** → add the tag list in the same doc |
| 4 | **Social preview** (optional) → 1280×640 art notes in [`GITHUB_ABOUT.md`](GITHUB_ABOUT.md) |
| 5 | Re-run `gh api` above — description must **not** mention Postgres blackboard |

**Copy source:** [`GITHUB_ABOUT.md`](GITHUB_ABOUT.md) · **SEO-aligned strings:** [`SEO_METADATA.md`](SEO_METADATA.md)

**Why it blocks:** Search, profile cards, and Show HN click-through use About — not the README H1. API still shows *Durable shared Postgres memory…* while README says **Awesome AI Coding**.

---

## Phase 1 — Optional rename (same repo ID, stars preserved)

| Step | Action |
|------|--------|
| 1 | **Settings → General → Repository name** → `awesome-ai-coding` |
| 2 | Update bookmarks / HN URL in [`HACKER_NEWS.md`](HACKER_NEWS.md) and [`SHARE.md`](SHARE.md) |
| 3 | Run checklist in [`RENAME_AND_SHIP.md`](../RENAME_AND_SHIP.md) |

Stars and issue numbers stay on the repository; only the slug changes.

---

## Phase 2 — First awesome-list PRs (after About matches README)

Open **one PR at a time**. All four docs are synced to **198** entries on `main`.

| Order | Target | Paste doc | Notes |
|-------|--------|-----------|--------|
| 1 | [punkpeye/awesome-mcp-servers](https://github.com/punkpeye/awesome-mcp-servers) | [`AWESOME_MCP_PR.md`](AWESOME_MCP_PR.md) | Companion “AI coding install order,” not duplicate inventory |
| 2 | [PatrickJS/awesome-cursorrules](https://github.com/PatrickJS/awesome-cursorrules) | [`AWESOME_CURSORRULES_PR.md`](AWESOME_CURSORRULES_PR.md) | Rules / `.cursor` patterns row |
| 3 | [e2b-dev/awesome-ai-agents](https://github.com/e2b-dev/awesome-ai-agents) | [`AWESOME_AGENTIC_PR.md`](AWESOME_AGENTIC_PR.md) | Agent frameworks & OSS agents |
| 4 | [sindresorhus/awesome](https://github.com/sindresorhus/awesome) | [`AWESOME_README_PR.md`](AWESOME_README_PR.md) | Wait until ~100+ stars or strong traction |

**Do not** open these while About still says Postgres blackboard — reviewers click the repo link first.

---

## Phase 3 — Show HN (after Phase 0; optional Phase 1)

| Step | Action |
|------|--------|
| 1 | Complete pre-flight in [`HACKER_NEWS.md`](HACKER_NEWS.md) |
| 2 | Post Tue–Thu morning US Eastern |
| 3 | Paste fresh status on [#12](https://github.com/GitDakky/agent-blackboard/issues/12) from [`ISSUE_12_STATUS.md`](ISSUE_12_STATUS.md) |

Short title + first comment: [`SHARE.md`](SHARE.md). Full checklist: [`LAUNCH_CHECKLIST.md`](LAUNCH_CHECKLIST.md) · index: [`DISTRO_INDEX.md`](DISTRO_INDEX.md).

---

## What the bot can still do (no blocker)

- Add curated rows to `data/entries.yaml` (≤1 batch/hour policy).
- Refresh star metrics via `scripts/refresh-metrics.sh`.
- Ship more paste-ready distro docs.

**Goal:** **1,000,000** stars — fix trust signals (About, rename, first PRs) before another catalog-only timer.

**External distro check @ 2026-12-13T12:00Z (timer `github-1m-stars`):** API still *Durable shared Postgres memory…* · `topics: []` · `forks: 0` · `has_discussions: false` — **SKIP** HN/PH/social execution (Phase 0 not green) · awesome-list PRs **not opened** (paste-ready, blocked on About) · [`ENTRY_BATCH_1240Z.md`](ENTRY_BATCH_1240Z.md) land **≥12:38Z** · prior tick @ **11:50Z** (`710a65e`).

**Prior external distro check @ 2026-12-13T10:50Z (timer `github-1m-stars`):** API still *Durable shared Postgres memory…* · `topics: []` · `has_discussions: false` — **SKIP** HN/PH/social execution (Phase 0 not green) · HN preflight API verify **OK** @ **240**/**200** (`14a5bf3`) · prior land/refresh @ **10:40Z** (no dup).

**Prior external distro check @ 2026-12-13T10:00Z (timer `github-1m-stars`):** API still *Durable shared Postgres memory…* · `topics: []` · `has_discussions: false` — **SKIP** HN/PH/social execution (Phase 0 not green) · prior distro sync @ **09:50Z** (no dup).

**Prior external distro check @ 2026-12-13T09:50Z (timer `github-1m-stars`):** API still *Durable shared Postgres memory…* · `topics: []` · `has_discussions: false` — **SKIP** HN/PH/social execution (Phase 0 not green) · HN preflight API verify **OK** @ **234**/**194** (`fbbc43f`).

**Prior external distro check @ 2026-12-13T09:30Z (timer `github-1m-stars`):** API still *Durable shared Postgres memory…* · `topics: []` · `has_discussions: false` — **SKIP** HN/PH/social execution (Phase 0 not green).

**Prior external distro check @ 2026-12-13T09:20Z (timer `github-1m-stars`):** API still *Durable shared Postgres memory…* · `topics: []` · `has_discussions: false` — **SKIP** HN/PH/social execution (Phase 0 not green).

**Prior external distro check @ 2026-12-13T09:00Z (timer `github-1m-stars`):** API still *Durable shared Postgres memory…* · `topics: []` · `has_discussions: false` — **SKIP** HN/PH/social execution (Phase 0 not green).

**Prior external distro check @ 2026-12-13T08:50Z (timer `github-1m-stars`):** API still *Durable shared Postgres memory…* · `topics: []` · `has_discussions: false` — **SKIP** HN/PH/social execution (Phase 0 not green).

**Prior external distro check @ 2026-12-13T08:20Z (timer `github-1m-stars`):** API still *Durable shared Postgres memory…* · `topics: []` · `has_discussions: false` — **SKIP** HN/PH/social execution (Phase 0 not green).

**Prior external distro check @ 2026-12-13T08:00Z (timer `github-1m-stars`):** API still *Durable shared Postgres memory…* · `topics: []` · `has_discussions: false` — **SKIP** HN/PH/social execution (Phase 0 not green).

**Prior external distro check @ 2026-12-13T07:50Z (timer `github-1m-stars`):** API still *Durable shared Postgres memory…* · `topics: []` · `has_discussions: false` — **SKIP** HN/PH/social execution (Phase 0 not green).

**Prior external distro check @ 2026-12-13T07:20Z (timer `github-1m-stars`):** API still *Durable shared Postgres memory…* · `topics: []` · `has_discussions: false` — **SKIP** HN/PH/social execution (Phase 0 not green).

**Prior external distro check @ 2026-12-13T07:00Z (timer `github-1m-stars`):** API still *Durable shared Postgres memory…* · `topics: []` · `has_discussions: false` — **SKIP** HN/PH/social execution (Phase 0 not green).

**Prior external distro check @ 2026-12-13T06:10Z (timer `github-1m-stars`):** API still *Durable shared Postgres memory…* · `topics: []` · `has_discussions: false` — **SKIP** HN/PH/social execution (Phase 0 not green).

**Prior external distro check @ 2026-12-13T06:00Z (timer `github-1m-stars`):** API still *Durable shared Postgres memory…* · `topics: []` · `has_discussions: false` — **SKIP** HN/PH/social execution (Phase 0 not green).

**Prior external distro check @ 2026-12-13T05:50Z (timer `github-1m-stars`):** API still *Durable shared Postgres memory…* · `topics: []` · `has_discussions: false` — **SKIP** HN/PH/social execution (Phase 0 not green).

**Prior external distro check @ 2026-12-13T05:30Z (timer `github-1m-stars`):** API still *Durable shared Postgres memory…* · `topics: []` · `has_discussions: false` — **SKIP** HN/PH/social execution (Phase 0 not green).

**Prior external distro check @ 2026-12-13T05:00Z (timer `github-1m-stars`):** API still *Durable shared Postgres memory…* · `topics: []` · `has_discussions: false` — **SKIP** HN/PH/social execution (Phase 0 not green).