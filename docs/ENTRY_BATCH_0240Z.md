# Entry batch prep — land @ 2026-12-13T02:40Z

**Prepared:** 2026-12-13T01:30Z (timer `github-1m-stars`) · **Do not merge** until **02:40Z** ([`LAUNCH_CHECKLIST.md`](LAUNCH_CHECKLIST.md)) — assumes [`ENTRY_BATCH_0140Z.md`](ENTRY_BATCH_0140Z.md) landed @ **01:40Z**: **186** tools, **146** tracked; post-land: **192** / **152**.

**Verified:** `github` slugs checked against `data/entries.yaml`, [`ENTRY_BATCH_0040Z.md`](ENTRY_BATCH_0040Z.md), and [`ENTRY_BATCH_0140Z.md`](ENTRY_BATCH_0140Z.md) — **no duplicate** `id` or `github` values (re-checked **2026-12-13T02:20Z** (timer `github-1m-stars`): `github/github-mcp-server`, `temporalio/temporal-mcp`, `modelcontextprotocol/python-sdk`, `modelcontextprotocol/typescript-sdk`, `modelcontextprotocol/inspector`, `clickhouse/mcp-clickhouse` all **200**; `ClickHouse/mcp-clickhouse` resolves case-insensitively).

**On land:** append YAML below to end of `data/entries.yaml`, run `scripts/refresh-metrics.sh` && `scripts/generate-readme.py`, sync awesome PR counts → **192** tools (**152** tracked).

## Append to `data/entries.yaml`

```yaml
  # --- Batch @ 2026-12-13T02:40Z (timer github-1m-stars) ---
  - id: github-mcp-server
    name: GitHub MCP Server
    category: mcp_servers
    link: https://github.com/github/github-mcp-server
    github: github/github-mcp-server
    description: Official GitHub MCP — issues, PRs, Actions, and repo context for IDE agents and Copilot.
    added: 2026-12-13
  - id: temporal-mcp
    name: Temporal MCP
    category: mcp_servers
    link: https://github.com/temporalio/temporal-mcp
    github: temporalio/temporal-mcp
    description: Official Temporal MCP — workflows, schedules, and namespace ops from coding agents.
    added: 2026-12-13
  - id: mcp-python-sdk
    name: MCP Python SDK
    category: mcp_servers
    link: https://github.com/modelcontextprotocol/python-sdk
    github: modelcontextprotocol/python-sdk
    description: Official Model Context Protocol Python SDK — build and wire MCP servers in agent stacks.
    added: 2026-12-13
  - id: mcp-typescript-sdk
    name: MCP TypeScript SDK
    category: mcp_servers
    link: https://github.com/modelcontextprotocol/typescript-sdk
    github: modelcontextprotocol/typescript-sdk
    description: Official MCP TypeScript SDK — MCP clients and servers for Node and browser tooling.
    added: 2026-12-13
  - id: mcp-inspector
    name: MCP Inspector
    category: mcp_servers
    link: https://github.com/modelcontextprotocol/inspector
    github: modelcontextprotocol/inspector
    description: Official MCP Inspector — debug tools, resources, and prompts when integrating MCP servers.
    added: 2026-12-13
  - id: clickhouse-mcp
    name: ClickHouse MCP
    category: mcp_servers
    link: https://github.com/clickhouse/mcp-clickhouse
    github: clickhouse/mcp-clickhouse
    description: Official ClickHouse MCP — run queries and inspect databases from agent sessions.
    added: 2026-12-13
```

## Slug reference

| Entry `id` | `github` slug | Notes |
|------------|---------------|--------|
| `github-mcp-server` | `github/github-mcp-server` | GitHub-maintained MCP |
| `temporal-mcp` | `temporalio/temporal-mcp` | Temporal official |
| `mcp-python-sdk` | `modelcontextprotocol/python-sdk` | MCP spec reference SDK |
| `mcp-typescript-sdk` | `modelcontextprotocol/typescript-sdk` | MCP spec reference SDK |
| `mcp-inspector` | `modelcontextprotocol/inspector` | Debug / devtools |
| `clickhouse-mcp` | `clickhouse/mcp-clickhouse` | ClickHouse official |