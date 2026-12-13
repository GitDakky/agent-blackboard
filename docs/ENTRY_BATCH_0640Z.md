# Entry batch prep — land @ 2026-12-13T06:40Z

**Prepared:** 2026-12-13T05:00Z · **re-finalized** 2026-12-13T05:30Z · **re-finalized** 2026-12-13T06:00Z · **re-finalized** 2026-12-13T06:10Z · **re-finalized** 2026-12-13T06:30Z (timer `github-1m-stars`) · **Do not merge** until **06:40Z** ([`LAUNCH_CHECKLIST.md`](LAUNCH_CHECKLIST.md)) — assumes [`ENTRY_BATCH_0540Z.md`](ENTRY_BATCH_0540Z.md) landed @ **05:40Z**: **210** tools, **170** tracked; post-land: **216** / **176**.

**Verified:** `github` slugs checked against `data/entries.yaml`, [`ENTRY_BATCH_0040Z.md`](ENTRY_BATCH_0040Z.md), [`ENTRY_BATCH_0140Z.md`](ENTRY_BATCH_0140Z.md), [`ENTRY_BATCH_0240Z.md`](ENTRY_BATCH_0240Z.md), [`ENTRY_BATCH_0340Z.md`](ENTRY_BATCH_0340Z.md), [`ENTRY_BATCH_0440Z.md`](ENTRY_BATCH_0440Z.md), and [`ENTRY_BATCH_0540Z.md`](ENTRY_BATCH_0540Z.md) (landed **05:40Z**) — **no duplicate** `id` or `github` values (re-finalized **2026-12-13T06:30Z**: `railwayapp/railway-mcp-server`, `google/mcp`, `IBM/mcp-context-forge`, `buildkite/buildkite-mcp-server`, `wix/wix-mcp`, `excalidraw/excalidraw-mcp` all **200**; batch **ready to land** @ **06:40Z** after [`ENTRY_BATCH_0540Z.md`](ENTRY_BATCH_0540Z.md) @ **05:40Z**).

**On land:** append YAML below to end of `data/entries.yaml`, run `scripts/refresh-metrics.sh` && `scripts/generate-readme.py`, sync awesome PR counts → **216** tools (**176** tracked).

## Append to `data/entries.yaml`

```yaml
  # --- Batch @ 2026-12-13T06:40Z (timer github-1m-stars) ---
  - id: railway-mcp
    name: Railway MCP
    category: mcp_servers
    link: https://github.com/railwayapp/railway-mcp-server
    github: railwayapp/railway-mcp-server
    description: Official Railway MCP — deploy and manage services, env vars, and logs from coding agents.
    added: 2026-12-13
  - id: google-mcp
    name: Google MCP
    category: mcp_servers
    link: https://github.com/google/mcp
    github: google/mcp
    description: Google MCP samples and servers — Gemini, Cloud, and Workspace tooling for agent integrations.
    added: 2026-12-13
  - id: ibm-context-forge-mcp
    name: IBM MCP Context Forge
    category: mcp_servers
    link: https://github.com/IBM/mcp-context-forge
    github: IBM/mcp-context-forge
    description: IBM Context Forge MCP — enterprise context gateways and governed tool routing for agents.
    added: 2026-12-13
  - id: buildkite-mcp
    name: Buildkite MCP
    category: mcp_servers
    link: https://github.com/buildkite/buildkite-mcp-server
    github: buildkite/buildkite-mcp-server
    description: Official Buildkite MCP — pipelines, builds, and CI status for agent-driven delivery workflows.
    added: 2026-12-13
  - id: wix-mcp
    name: Wix MCP
    category: mcp_servers
    link: https://github.com/wix/wix-mcp
    github: wix/wix-mcp
    description: Wix MCP — site, CMS, and headless APIs for agents building on the Wix platform.
    added: 2026-12-13
  - id: excalidraw-mcp
    name: Excalidraw MCP
    category: mcp_servers
    link: https://github.com/excalidraw/excalidraw-mcp
    github: excalidraw/excalidraw-mcp
    description: Excalidraw MCP — create and edit whiteboard diagrams from coding and planning agents.
    added: 2026-12-13
```

## Slug reference

| Entry `id` | `github` slug | Notes |
|------------|---------------|--------|
| `railway-mcp` | `railwayapp/railway-mcp-server` | Railway official |
| `google-mcp` | `google/mcp` | Google MCP monorepo |
| `ibm-context-forge-mcp` | `IBM/mcp-context-forge` | IBM Context Forge |
| `buildkite-mcp` | `buildkite/buildkite-mcp-server` | Buildkite official |
| `wix-mcp` | `wix/wix-mcp` | Wix platform |
| `excalidraw-mcp` | `excalidraw/excalidraw-mcp` | Diagramming |