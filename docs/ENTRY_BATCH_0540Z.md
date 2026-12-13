# Entry batch prep — land @ 2026-12-13T05:40Z

**Prepared:** 2026-12-13T04:00Z (timer `github-1m-stars`) · **Do not merge** until **05:40Z** ([`LAUNCH_CHECKLIST.md`](LAUNCH_CHECKLIST.md)) — assumes [`ENTRY_BATCH_0440Z.md`](ENTRY_BATCH_0440Z.md) landed @ **04:40Z**: **204** tools, **164** tracked; post-land: **210** / **170**.

**Verified:** `github` slugs checked against `data/entries.yaml`, [`ENTRY_BATCH_0040Z.md`](ENTRY_BATCH_0040Z.md), [`ENTRY_BATCH_0140Z.md`](ENTRY_BATCH_0140Z.md), [`ENTRY_BATCH_0240Z.md`](ENTRY_BATCH_0240Z.md), [`ENTRY_BATCH_0340Z.md`](ENTRY_BATCH_0340Z.md), and [`ENTRY_BATCH_0440Z.md`](ENTRY_BATCH_0440Z.md) (landed **04:40Z**) — **no duplicate** `id` or `github` values (re-finalized **2026-12-13T05:20Z**: `okta/okta-mcp-server`, `huggingface/hf-mcp-server`, `CrowdStrike/falcon-mcp`, `jetbrains/mcp-jetbrains`, `planetscale/mcp-server`, `upstash/mcp-server` all **200**; batch **ready to land** @ **05:40Z**).

**On land:** append YAML below to end of `data/entries.yaml`, run `scripts/refresh-metrics.sh` && `scripts/generate-readme.py`, sync awesome PR counts → **210** tools (**170** tracked).

## Append to `data/entries.yaml`

```yaml
  # --- Batch @ 2026-12-13T05:40Z (timer github-1m-stars) ---
  - id: okta-mcp
    name: Okta MCP Server
    category: mcp_servers
    link: https://github.com/okta/okta-mcp-server
    github: okta/okta-mcp-server
    description: Official Okta MCP — users, groups, and app assignments for identity-aware agent workflows.
    added: 2026-12-13
  - id: huggingface-mcp
    name: Hugging Face MCP
    category: mcp_servers
    link: https://github.com/huggingface/hf-mcp-server
    github: huggingface/hf-mcp-server
    description: Official Hugging Face MCP — models, datasets, Spaces, and Hub context for ML coding agents.
    added: 2026-12-13
  - id: crowdstrike-mcp
    name: CrowdStrike Falcon MCP
    category: mcp_servers
    link: https://github.com/CrowdStrike/falcon-mcp
    github: CrowdStrike/falcon-mcp
    description: CrowdStrike Falcon MCP — detections, incidents, and endpoint context for security automation agents.
    added: 2026-12-13
  - id: jetbrains-mcp
    name: JetBrains MCP
    category: mcp_servers
    link: https://github.com/jetbrains/mcp-jetbrains
    github: jetbrains/mcp-jetbrains
    description: Official JetBrains MCP — IDE project context and tooling hooks for JetBrains-based coding agents.
    added: 2026-12-13
  - id: planetscale-mcp
    name: PlanetScale MCP
    category: mcp_servers
    link: https://github.com/planetscale/mcp-server
    github: planetscale/mcp-server
    description: Official PlanetScale MCP — branches, schemas, and Vitess-backed MySQL ops from coding agents.
    added: 2026-12-13
  - id: upstash-mcp
    name: Upstash MCP
    category: mcp_servers
    link: https://github.com/upstash/mcp-server
    github: upstash/mcp-server
    description: Official Upstash MCP — Redis, QStash, and serverless data APIs for agent backends.
    added: 2026-12-13
```

## Slug reference

| Entry `id` | `github` slug | Notes |
|------------|---------------|--------|
| `okta-mcp` | `okta/okta-mcp-server` | Okta official |
| `huggingface-mcp` | `huggingface/hf-mcp-server` | Hugging Face official |
| `crowdstrike-mcp` | `CrowdStrike/falcon-mcp` | CrowdStrike Falcon |
| `jetbrains-mcp` | `jetbrains/mcp-jetbrains` | JetBrains official |
| `planetscale-mcp` | `planetscale/mcp-server` | PlanetScale official |
| `upstash-mcp` | `upstash/mcp-server` | Upstash official (distinct from Context7 row) |