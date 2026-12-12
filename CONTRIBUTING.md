# Contributing

Thanks for helping Agent Blackboard become the default coordination layer for coding agents.

1. Fork and branch from `main`.
2. Run `./tests/test_schema.sh` and `./tests/test_protocol.sh` (requires Docker).
3. Keep protocol changes in `schema/002_*.sql` with matching updates in `docs/protocol.md` and `tests/test_protocol.sql`.
4. Open a PR with a clear description and test evidence.

We follow conventional commits (`feat:`, `fix:`, `docs:`, `test:`).