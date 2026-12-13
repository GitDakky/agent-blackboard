# Entry batch prep — land @ 2026-12-13T04:40Z

**Prepared:** 2026-12-13T03:30Z (timer `github-1m-stars`) · **Do not merge** until **04:40Z** ([`LAUNCH_CHECKLIST.md`](LAUNCH_CHECKLIST.md)) — assumes [`ENTRY_BATCH_0340Z.md`](ENTRY_BATCH_0340Z.md) landed @ **03:40Z**: **198** tools, **158** tracked; post-land: **204** / **164**.

**Verified:** `github` slugs checked against `data/entries.yaml`, [`ENTRY_BATCH_0040Z.md`](ENTRY_BATCH_0040Z.md), [`ENTRY_BATCH_0140Z.md`](ENTRY_BATCH_0140Z.md), [`ENTRY_BATCH_0240Z.md`](ENTRY_BATCH_0240Z.md), and [`ENTRY_BATCH_0340Z.md`](ENTRY_BATCH_0340Z.md) (landed **03:40Z**) — **no duplicate** `id` or `github` values (re-finalized **2026-12-13T04:20Z**: `heroku/heroku-mcp-server`, `digitalocean/digitalocean-mcp`, `HubSpot/mcp-server`, `salesforcecli/mcp`, `mondaycom/mcp`, `zapier/mcp` all **200**; batch **ready to land** @ **04:40Z**).

**On land:** append YAML below to end of `data/entries.yaml`, run `scripts/refresh-metrics.sh` && `scripts/generate-readme.py`, sync awesome PR counts → **204** tools (**164** tracked).

## Append to `data/entries.yaml`

```yaml
  # --- Batch @ 2026-12-13T04:40Z (timer github-1m-stars) ---
  - id: heroku-mcp
    name: Heroku MCP Server
    category: mcp_servers
    link: https://github.com/heroku/heroku-mcp-server
    github: heroku/heroku-mcp-server
    description: Official Heroku Platform MCP — apps, dynos, and add-ons via the Heroku CLI from coding agents.
    added: 2026-12-13
  - id: digitalocean-mcp
    name: DigitalOcean MCP
    category: mcp_servers
    link: https://github.com/digitalocean/digitalocean-mcp
    github: digitalocean/digitalocean-mcp
    description: Official DigitalOcean MCP — deploy and manage App Platform apps and resources from IDE agents.
    added: 2026-12-13
  - id: hubspot-mcp
    name: HubSpot MCP
    category: mcp_servers
    link: https://github.com/HubSpot/mcp-server
    github: HubSpot/mcp-server
    description: Official HubSpot MCP — CRM objects, pipelines, and marketing data for agent-driven sales workflows.
    added: 2026-12-13
  - id: salesforce-mcp
    name: Salesforce CLI MCP
    category: mcp_servers
    link: https://github.com/salesforcecli/mcp
    github: salesforcecli/mcp
    description: Salesforce CLI MCP — org metadata, SOQL, and deployment context for coding agents on Salesforce stacks.
    added: 2026-12-13
  - id: monday-mcp
    name: monday.com MCP
    category: mcp_servers
    link: https://github.com/mondaycom/mcp
    github: mondaycom/mcp
    description: Official monday.com MCP — boards, items, and structured work data for reliable agent automation.
    added: 2026-12-13
  - id: zapier-mcp
    name: Zapier MCP
    category: mcp_servers
    link: https://github.com/zapier/mcp
    github: zapier/mcp
    description: Official Zapier MCP plugin distribution — wire hosted Zaps and app actions into MCP-capable clients.
    added: 2026-12-13
```

## Slug reference

| Entry `id` | `github` slug | Notes |
|------------|---------------|--------|
| `heroku-mcp` | `heroku/heroku-mcp-server` | Heroku Platform official |
| `digitalocean-mcp` | `digitalocean/digitalocean-mcp` | DigitalOcean official |
| `hubspot-mcp` | `HubSpot/mcp-server` | HubSpot official |
| `salesforce-mcp` | `salesforcecli/mcp` | Salesforce CLI team |
| `monday-mcp` | `mondaycom/mcp` | monday.com official |
| `zapier-mcp` | `zapier/mcp` | Zapier hosted MCP plugin |