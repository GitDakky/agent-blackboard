# Entry batch prep — land @ 2026-12-13T07:40Z

**Prepared:** 2026-12-13T06:00Z · **re-finalized** 2026-12-13T06:50Z · **re-finalized** 2026-12-13T07:00Z · **re-finalized** 2026-12-13T07:20Z (timer `github-1m-stars`) · **Do not merge** until **07:40Z** ([`LAUNCH_CHECKLIST.md`](LAUNCH_CHECKLIST.md)) — assumes [`ENTRY_BATCH_0640Z.md`](ENTRY_BATCH_0640Z.md) landed @ **06:40Z**: **216** tools, **176** tracked; post-land: **222** / **182**.

**Verified:** `github` slugs checked against `data/entries.yaml`, [`ENTRY_BATCH_0040Z.md`](ENTRY_BATCH_0040Z.md), [`ENTRY_BATCH_0140Z.md`](ENTRY_BATCH_0140Z.md), [`ENTRY_BATCH_0240Z.md`](ENTRY_BATCH_0240Z.md), [`ENTRY_BATCH_0340Z.md`](ENTRY_BATCH_0340Z.md), [`ENTRY_BATCH_0440Z.md`](ENTRY_BATCH_0440Z.md), [`ENTRY_BATCH_0540Z.md`](ENTRY_BATCH_0540Z.md) (landed **05:40Z**), and [`ENTRY_BATCH_0640Z.md`](ENTRY_BATCH_0640Z.md) (landed **06:40Z**) — **no duplicate** `id` or `github` values (re-finalized **2026-12-13T07:00Z**: `vercel/next-devtools-mcp`, `postmanlabs/postman-mcp-server`, `figma/mcp-server-guide`, `superfly/sprites-mcp`, `fly-apps/mcp-internal-dns`, `Shopify/dev-mcp-gemini-cli` all **200**; batch **ready to land** @ **07:40Z** after [`ENTRY_BATCH_0640Z.md`](ENTRY_BATCH_0640Z.md) @ **06:40Z** — [`ENTRY_BATCH_0640Z.md`](ENTRY_BATCH_0640Z.md) **landed**)

**On land:** append YAML below to end of `data/entries.yaml`, run `scripts/refresh-metrics.sh` && `scripts/generate-readme.py`, sync awesome PR counts → **222** tools (**182** tracked).

## Append to `data/entries.yaml`

```yaml
  # --- Batch @ 2026-12-13T07:40Z (timer github-1m-stars) ---
  - id: vercel-next-devtools-mcp
    name: Vercel Next.js DevTools MCP
    category: mcp_servers
    link: https://github.com/vercel/next-devtools-mcp
    github: vercel/next-devtools-mcp
    description: Official Vercel Next.js DevTools MCP — App Router diagnostics and dev server context for coding agents.
    added: 2026-12-13
  - id: postman-mcp
    name: Postman MCP Server
    category: mcp_servers
    link: https://github.com/postmanlabs/postman-mcp-server
    github: postmanlabs/postman-mcp-server
    description: Official Postman MCP — collections, OpenAPI specs, and environments for API testing from IDE agents.
    added: 2026-12-13
  - id: figma-mcp-guide
    name: Figma MCP Server Guide
    category: mcp_servers
    link: https://github.com/figma/mcp-server-guide
    github: figma/mcp-server-guide
    description: Figma Dev Mode MCP reference — design context, variables, and Code Connect workflows for agents.
    added: 2026-12-13
  - id: fly-sprites-mcp
    name: Fly Sprites MCP
    category: mcp_servers
    link: https://github.com/superfly/sprites-mcp
    github: superfly/sprites-mcp
    description: Official Fly.io Sprites MCP — remote agent sandboxes with exec, files, and checkpoints on Fly.
    added: 2026-12-13
  - id: fly-internal-dns-mcp
    name: Fly Internal DNS MCP
    category: mcp_servers
    link: https://github.com/fly-apps/mcp-internal-dns
    github: fly-apps/mcp-internal-dns
    description: Fly.io internal DNS MCP — query 6PN records and service discovery from coding agents.
    added: 2026-12-13
  - id: shopify-dev-mcp-gemini
    name: Shopify Dev MCP (Gemini)
    category: mcp_servers
    link: https://github.com/Shopify/dev-mcp-gemini-cli
    github: Shopify/dev-mcp-gemini-cli
    description: Shopify Dev MCP setup for Gemini CLI — Admin API, theme, and app extension tooling for agents.
    added: 2026-12-13
```

## Slug reference

| Entry `id` | `github` slug | Notes |
|------------|---------------|--------|
| `vercel-next-devtools-mcp` | `vercel/next-devtools-mcp` | Vercel Next.js official |
| `postman-mcp` | `postmanlabs/postman-mcp-server` | Postman official |
| `figma-mcp-guide` | `figma/mcp-server-guide` | Figma Dev Mode MCP |
| `fly-sprites-mcp` | `superfly/sprites-mcp` | Fly Sprites official |
| `fly-internal-dns-mcp` | `fly-apps/mcp-internal-dns` | Fly.io 6PN DNS |
| `shopify-dev-mcp-gemini` | `Shopify/dev-mcp-gemini-cli` | Shopify Dev MCP |
