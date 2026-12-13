# Entry batch prep — land @ 2026-12-13T14:40Z

**Status:** **LANDED** @ **2026-12-13T14:40Z** (timer `github-1m-stars`) — **264** tools, **226** tracked; metrics `2026-12-13T14:39:59Z`.

**Prepared:** 2026-12-13T12:50Z (timer `github-1m-stars`) · assumes [`ENTRY_BATCH_1340Z.md`](ENTRY_BATCH_1340Z.md) **landed** @ **13:40Z** (land **≥13:38Z**): **258** tools, **220** tracked; post-land: **264** / **226**.

**Verified:** `github` slugs checked against `data/entries.yaml` and [`ENTRY_BATCH_1340Z.md`](ENTRY_BATCH_1340Z.md) — **no duplicate** `id` or `github` values (prepped **2026-12-13T12:50Z** on `main` @ **`9027453`**, metrics `2026-12-13T12:39:59Z`; re-verified **2026-12-13T14:20Z** @ **`478c1ef`**, slugs **6/6** **200** — land **≥14:38Z** only)

**On land:** append YAML below to end of `data/entries.yaml`, run `scripts/refresh-metrics.sh` && `scripts/generate-readme.py`, sync awesome PR counts → **264** tools (**226** tracked).

## Append to `data/entries.yaml`

```yaml
  # --- Batch @ 2026-12-13T14:40Z (timer github-1m-stars) ---
  - id: honeycomb-mcp
    name: Honeycomb MCP
    category: mcp_servers
    link: https://github.com/honeycombio/honeycomb-mcp
    github: honeycombio/honeycomb-mcp
    description: Honeycomb MCP — query traces, datasets, and SLO burn from IDE agents debugging production agent runs.
    added: 2026-12-13
  - id: vercel-mcp-handler
    name: Vercel MCP Handler
    category: mcp_servers
    link: https://github.com/vercel-labs/mcp-handler
    github: vercel-labs/mcp-handler
    description: Vercel MCP Handler — helpers and patterns for building and hosting MCP servers on Vercel edge and Node.
    added: 2026-12-13
  - id: mapbox-mcp-server
    name: Mapbox MCP Server
    category: mcp_servers
    link: https://github.com/mapbox/mcp-server
    github: mapbox/mcp-server
    description: Mapbox MCP — geocoding, directions, and map tiles for location-aware coding agents.
    added: 2026-12-13
  - id: harness-mcp-server
    name: Harness MCP Server
    category: mcp_servers
    link: https://github.com/harness/mcp-server
    github: harness/mcp-server
    description: Official Harness MCP — pipelines, deployments, and feature flags for CI/CD-aware agent workflows.
    added: 2026-12-13
  - id: microsoft-clarity-mcp
    name: Microsoft Clarity MCP
    category: mcp_servers
    link: https://github.com/microsoft/clarity-mcp-server
    github: microsoft/clarity-mcp-server
    description: Microsoft Clarity MCP — session replays and heatmaps context for frontend-focused coding agents.
    added: 2026-12-13
  - id: strands-agents-mcp
    name: Strands Agents MCP
    category: mcp_servers
    link: https://github.com/strands-agents/mcp-server
    github: strands-agents/mcp-server
    description: Strands Agents MCP — AWS Strands Agents docs and APIs for vibe-coding multi-step agents from the IDE.
    added: 2026-12-13
```

## Slug reference

| Entry `id` | `github` slug | Notes |
|------------|---------------|--------|
| `honeycomb-mcp` | `honeycombio/honeycomb-mcp` | Honeycomb observability |
| `vercel-mcp-handler` | `vercel-labs/mcp-handler` | Vercel MCP utilities |
| `mapbox-mcp-server` | `mapbox/mcp-server` | Mapbox maps API |
| `harness-mcp-server` | `harness/mcp-server` | Harness CI/CD |
| `microsoft-clarity-mcp` | `microsoft/clarity-mcp-server` | Clarity analytics |
| `strands-agents-mcp` | `strands-agents/mcp-server` | AWS Strands docs MCP |