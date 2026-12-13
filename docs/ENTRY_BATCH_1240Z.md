# Entry batch prep — land @ 2026-12-13T12:40Z

**Status:** **LANDED** @ **2026-12-13T12:40Z** (timer `github-1m-stars` @ **12:30Z** tick, land **≥12:38Z**) — **252** tools, **214** tracked; metrics `2026-12-13T12:39:59Z`.

**Prepared:** 2026-12-13T11:00Z · **finalized** 2026-12-13T11:30Z · [`ENTRY_BATCH_1140Z.md`](ENTRY_BATCH_1140Z.md) **landed** **11:40Z**.

**Verified:** six slugs **200** pre-land; **no duplicate** `id` or `github` vs prior batches.

**Next:** [`ENTRY_BATCH_1340Z.md`](ENTRY_BATCH_1340Z.md) @ **13:40Z** (land **≥13:38Z**) · then [`ENTRY_BATCH_1440Z.md`](ENTRY_BATCH_1440Z.md) **prepped** @ **14:40Z**.

**Landed YAML** (append-only; now on `main`):

## Append to `data/entries.yaml`

```yaml
  # --- Batch @ 2026-12-13T12:40Z (timer github-1m-stars) ---
  - id: browserbase-mcp-server
    name: Browserbase MCP Server
    category: mcp_servers
    link: https://github.com/browserbase/mcp-server-browserbase
    github: browserbase/mcp-server-browserbase
    description: Browserbase MCP — cloud headless browsers, sessions, and automation for agent scraping loops.
    added: 2026-12-13
  - id: slack-mcp-server
    name: Slack MCP Server
    category: mcp_servers
    link: https://github.com/korotovsky/slack-mcp-server
    github: korotovsky/slack-mcp-server
    description: Slack MCP — channels, messages, and workspace search for coding agents coordinating in Slack.
    added: 2026-12-13
  - id: mysql-mcp-server
    name: MySQL MCP Server
    category: mcp_servers
    link: https://github.com/benborla/mcp-server-mysql
    github: benborla/mcp-server-mysql
    description: MySQL MCP — schema introspection, queries, and safe read/write SQL from IDE coding agents.
    added: 2026-12-13
  - id: render-mcp-server
    name: Render MCP Server
    category: mcp_servers
    link: https://github.com/render-oss/render-mcp-server
    github: render-oss/render-mcp-server
    description: Official Render MCP — services, deploys, and logs for agents shipping to Render infrastructure.
    added: 2026-12-13
  - id: matlab-mcp-server
    name: MATLAB MCP Server
    category: mcp_servers
    link: https://github.com/matlab/matlab-mcp-server
    github: matlab/matlab-mcp-server
    description: Official MathWorks MATLAB MCP — run MATLAB code, toolboxes, and plots from agent tool loops.
    added: 2026-12-13
  - id: prisma-mcp
    name: Prisma MCP
    category: mcp_servers
    link: https://github.com/prisma/mcp
    github: prisma/mcp
    description: Prisma MCP — schema, migrations, and database introspection for TypeScript data layers in agents.
    added: 2026-12-13
```

## Slug reference

| Entry `id` | `github` slug | Notes |
|------------|---------------|--------|
| `browserbase-mcp-server` | `browserbase/mcp-server-browserbase` | Browserbase cloud browsers |
| `slack-mcp-server` | `korotovsky/slack-mcp-server` | Slack workspace MCP |
| `mysql-mcp-server` | `benborla/mcp-server-mysql` | MySQL SQL MCP |
| `render-mcp-server` | `render-oss/render-mcp-server` | Render deploy MCP |
| `matlab-mcp-server` | `matlab/matlab-mcp-server` | MATLAB official MCP |
| `prisma-mcp` | `prisma/mcp` | Prisma ORM MCP |