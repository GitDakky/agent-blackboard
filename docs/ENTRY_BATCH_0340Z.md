# Entry batch prep — land @ 2026-12-13T03:40Z

**Prepared:** 2026-12-13T02:30Z (timer `github-1m-stars`) · **Do not merge** until **03:40Z** ([`LAUNCH_CHECKLIST.md`](LAUNCH_CHECKLIST.md)) — assumes [`ENTRY_BATCH_0240Z.md`](ENTRY_BATCH_0240Z.md) landed @ **02:40Z**: **192** tools, **152** tracked; post-land: **198** / **158**.

**Verified:** `github` slugs checked against `data/entries.yaml`, [`ENTRY_BATCH_0040Z.md`](ENTRY_BATCH_0040Z.md), [`ENTRY_BATCH_0140Z.md`](ENTRY_BATCH_0140Z.md), and [`ENTRY_BATCH_0240Z.md`](ENTRY_BATCH_0240Z.md) (landed @ **02:40Z**) — **no duplicate** `id` or `github` values (re-checked **2026-12-13T02:30Z** · **finalized 2026-12-13T03:00Z** · **re-finalized 2026-12-13T03:20Z** (timer `github-1m-stars`): `netlify/netlify-mcp`, `auth0/auth0-mcp-server`, `dbt-labs/dbt-mcp`, `launchdarkly/mcp-server`, `newrelic/mcp-server`, `twilio-labs/mcp` all **200**; batch **ready to land** @ **03:40Z**).

**On land:** append YAML below to end of `data/entries.yaml`, run `scripts/refresh-metrics.sh` && `scripts/generate-readme.py`, sync awesome PR counts → **198** tools (**158** tracked).

## Append to `data/entries.yaml`

```yaml
  # --- Batch @ 2026-12-13T03:40Z (timer github-1m-stars) ---
  - id: netlify-mcp
    name: Netlify MCP
    category: mcp_servers
    link: https://github.com/netlify/netlify-mcp
    github: netlify/netlify-mcp
    description: Official Netlify MCP — deploy sites, manage env vars, and inspect builds from coding agents.
    added: 2026-12-13
  - id: auth0-mcp
    name: Auth0 MCP Server
    category: mcp_servers
    link: https://github.com/auth0/auth0-mcp-server
    github: auth0/auth0-mcp-server
    description: Official Auth0 MCP — tenants, applications, and user management for agent-driven auth workflows.
    added: 2026-12-13
  - id: dbt-mcp
    name: dbt MCP
    category: mcp_servers
    link: https://github.com/dbt-labs/dbt-mcp
    github: dbt-labs/dbt-mcp
    description: Official dbt Labs MCP — projects, models, and lineage context for analytics engineering agents.
    added: 2026-12-13
  - id: launchdarkly-mcp
    name: LaunchDarkly MCP
    category: mcp_servers
    link: https://github.com/launchdarkly/mcp-server
    github: launchdarkly/mcp-server
    description: Official LaunchDarkly MCP — feature flags and environments from IDE agents without dashboard tab switching.
    added: 2026-12-13
  - id: newrelic-mcp
    name: New Relic MCP
    category: mcp_servers
    link: https://github.com/newrelic/mcp-server
    github: newrelic/mcp-server
    description: Official New Relic MCP — query NRQL, entities, and alerts for observability-aware coding agents.
    added: 2026-12-13
  - id: twilio-mcp
    name: Twilio MCP
    category: mcp_servers
    link: https://github.com/twilio-labs/mcp
    github: twilio-labs/mcp
    description: Twilio Labs MCP — SMS, voice, and Verify APIs wired into agent clients for comms automation.
    added: 2026-12-13
```

## Slug reference

| Entry `id` | `github` slug | Notes |
|------------|---------------|--------|
| `netlify-mcp` | `netlify/netlify-mcp` | Netlify official |
| `auth0-mcp` | `auth0/auth0-mcp-server` | Auth0 official |
| `dbt-mcp` | `dbt-labs/dbt-mcp` | dbt Labs official |
| `launchdarkly-mcp` | `launchdarkly/mcp-server` | LaunchDarkly official |
| `newrelic-mcp` | `newrelic/mcp-server` | New Relic official |
| `twilio-mcp` | `twilio-labs/mcp` | Twilio Labs |