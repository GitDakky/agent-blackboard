# Entry batch prep — land @ 2026-12-13T12:40Z

**Next timer:** **READY** for **12:40Z** — do not land until then ([`LAUNCH_CHECKLIST.md`](LAUNCH_CHECKLIST.md)).

**Prepared:** 2026-12-13T11:00Z · **finalized** 2026-12-13T11:30Z (timer `github-1m-stars`) · assumes [`ENTRY_BATCH_1140Z.md`](ENTRY_BATCH_1140Z.md) **landed** @ **11:40Z**: **246** tools, **208** tracked; post-land: **252** / **212**.

**Verified:** `github` slugs checked against `data/entries.yaml`, prior entry batch docs through [`ENTRY_BATCH_1140Z.md`](ENTRY_BATCH_1140Z.md) (land **11:40Z**) — **no duplicate** `id` or `github` values (finalized **2026-12-13T11:30Z** on `main` @ **`2533f4b`**, metrics `2026-12-13T11:12:13Z`; `browserbase/mcp-server-browserbase`, `korotovsky/slack-mcp-server`, `benborla/mcp-server-mysql`, `render-oss/render-mcp-server`, `matlab/matlab-mcp-server`, `prisma/mcp` all **200**; batch **ready to land** @ **12:40Z** after [`ENTRY_BATCH_1140Z.md`](ENTRY_BATCH_1140Z.md) @ **11:40Z**)

**On land:** append YAML below to end of `data/entries.yaml`, run `scripts/refresh-metrics.sh` && `scripts/generate-readme.py`, sync awesome PR counts → **252** tools (**212** tracked).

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