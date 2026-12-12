# Contributing

Add tools in **`data/entries.yaml`** (generated `README.md` is not hand-edited).

## Quick rules

1. One entry per PR with `added: YYYY-MM-DD` (UTC) for new rows.
2. Include `github: owner/repo` when the OSS repo exists (enables stars + leaderboard).
3. Run `./scripts/refresh-metrics.sh`, `python3 scripts/generate-readme.py`, and `scripts/lint-links.sh`.
4. See [DAILY_REFRESH.md](DAILY_REFRESH.md) for the temporal / daily refresh model (stars, `added` dates, [`LEADERBOARD.md`](LEADERBOARD.md)).

**Batch adds:** group related OSS tools in one PR; run refresh so `metrics.json` and the leaderboard pick up new `github:` slugs.

One short phrase per tool explaining why a builder would care. No paid astroturf; no duplicate junk.

## Community norms

- **Disclosure:** if you maintain or work for a listed project, say so in the PR — we still welcome the row when the tool fits the install list.
- **Quality bar:** prefer widely used OSS, official MCPs, and tools builders actually install — not affiliate funnels or single-purpose forks of existing entries.
- **Trademarks:** names belong to their owners; list links and short factual descriptions only (**CC0** list text).
- **Discussion:** questions and “what’s missing from my stack?” belong in [GitHub Discussions](https://github.com/GitDakky/agent-blackboard/discussions) once enabled ([`docs/ENABLE_DISCUSSIONS.md`](docs/ENABLE_DISCUSSIONS.md)) or as PR comments.
- **Launch / distribution thread:** progress updates live on [issue #12](https://github.com/GitDakky/agent-blackboard/issues/12) — paste from [`docs/ISSUE_12_STATUS.md`](docs/ISSUE_12_STATUS.md) after maintainer ships; do not open duplicate tracking issues.

## Maintainer batch process

Timer-driven **6–8 tool** batches land on `main` between community PRs; if your tool is already queued in an open PR, maintainers may merge the earlier complete PR. Star counts refresh on a schedule — see [`DAILY_REFRESH.md`](DAILY_REFRESH.md).
