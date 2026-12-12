# Contributing

Add tools in **`data/entries.yaml`** (generated `README.md` is not hand-edited).

1. One entry per PR with `added: YYYY-MM-DD` (UTC) for new rows.
2. Include `github: owner/repo` when the OSS repo exists (enables stars + leaderboard).
3. Run `./scripts/refresh-metrics.sh`, `python3 scripts/generate-readme.py`, and `scripts/lint-links.sh`.
4. See [DAILY_REFRESH.md](DAILY_REFRESH.md) for the temporal / daily refresh model (stars, `added` dates, [`LEADERBOARD.md`](LEADERBOARD.md)).

**Batch adds:** group related OSS tools in one PR; run refresh so `metrics.json` and the leaderboard pick up new `github:` slugs.

One short phrase per tool explaining why a builder would care. No paid astroturf; no duplicate junk.