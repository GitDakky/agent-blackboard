# Entry batch prep — land @ 2026-12-13T01:40Z

**Prepared:** 2026-12-13T00:30Z (timer `github-1m-stars`) · **Do not merge** until **01:40Z** ([`LAUNCH_CHECKLIST.md`](LAUNCH_CHECKLIST.md)) — `main` today: **180** tools, **140** tracked; post-land: **186** / **146**.

**Verified:** `github` slugs checked against `data/entries.yaml` and [`ENTRY_BATCH_0040Z.md`](ENTRY_BATCH_0040Z.md) — **no duplicate** `id` or `github` values (re-checked **2026-12-13T01:20Z**: `awslabs/mcp`, `Azure/azure-mcp`, `Snowflake-Labs/mcp`, `elastic/mcp-server-elasticsearch`, `googleapis/mcp-toolbox`, `microsoft/mcp` all **200**). All six repos are vendor-maintained MCP servers or official catalogs.

**On land:** append YAML below to end of `data/entries.yaml`, run `scripts/refresh-metrics.sh` && `scripts/generate-readme.py`, sync awesome PR counts → **186** tools (**146** tracked).

## Append to `data/entries.yaml`

```yaml
  # --- Batch @ 2026-12-13T01:40Z (timer github-1m-stars) ---
  - id: aws-mcp
    name: AWS MCP
    category: mcp_servers
    link: https://github.com/awslabs/mcp
    github: awslabs/mcp
    description: Official AWS MCP servers — documentation, CDK, Terraform patterns, and cloud ops from coding agents.
    added: 2026-12-13
  - id: azure-mcp
    name: Azure MCP
    category: mcp_servers
    link: https://github.com/Azure/azure-mcp
    github: Azure/azure-mcp
    description: Microsoft Azure MCP — subscription resources, diagnostics, and deployment context for IDE agents.
    added: 2026-12-13
  - id: snowflake-mcp
    name: Snowflake MCP
    category: mcp_servers
    link: https://github.com/Snowflake-Labs/mcp
    github: Snowflake-Labs/mcp
    description: Snowflake Labs MCP — query warehouses, run SQL, and inspect schemas from agent sessions.
    added: 2026-12-13
  - id: elasticsearch-mcp
    name: Elasticsearch MCP
    category: mcp_servers
    link: https://github.com/elastic/mcp-server-elasticsearch
    github: elastic/mcp-server-elasticsearch
    description: Official Elastic MCP — search indices, run ES|QL, and debug observability stacks from agents.
    added: 2026-12-13
  - id: google-mcp-toolbox
    name: Google MCP Toolbox for Databases
    category: mcp_servers
    link: https://github.com/googleapis/mcp-toolbox
    github: googleapis/mcp-toolbox
    description: Open-source MCP server for AlloyDB, Cloud SQL, Spanner, and other Google Cloud databases.
    added: 2026-12-13
  - id: microsoft-mcp
    name: Microsoft MCP catalog
    category: mcp_servers
    link: https://github.com/microsoft/mcp
    github: microsoft/mcp
    description: Official Microsoft MCP server index — Graph, Fabric, and data-plane tools for Copilot and IDE clients.
    added: 2026-12-13
```

## Slug reference

| Entry `id` | `github` slug | Notes |
|------------|---------------|--------|
| `aws-mcp` | `awslabs/mcp` | AWS Labs monorepo of MCP servers |
| `azure-mcp` | `Azure/azure-mcp` | Official Azure team repo |
| `snowflake-mcp` | `Snowflake-Labs/mcp` | Snowflake Labs maintained |
| `elasticsearch-mcp` | `elastic/mcp-server-elasticsearch` | Official Elastic |
| `google-mcp-toolbox` | `googleapis/mcp-toolbox` | Database MCP toolbox |
| `microsoft-mcp` | `microsoft/mcp` | Catalog/README of Microsoft MCPs |