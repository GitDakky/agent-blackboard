# Entry batch prep — land @ 2026-12-13T16:40Z

> **PAUSED (owner 2026-12-13):** Hourly `ENTRY_BATCH_*` lands are **stopped**. Do **not** append this YAML via cloud timer. Revive only via an explicit owner-approved PR. See [`AGENT_SCHEDULE.md`](AGENT_SCHEDULE.md).

**Next timer:** ~~**PREP** for **16:40Z**~~ **STOPPED**

**Prepared:** 2026-12-13T14:50Z (timer `github-1m-stars`) · assumes [`ENTRY_BATCH_1540Z.md`](ENTRY_BATCH_1540Z.md) **landed** @ **15:40Z** (land **≥15:38Z**): **270** tools, **232** tracked; post-land: **276** / **238**.

**Verified:** `github` slugs checked against `data/entries.yaml`, [`ENTRY_BATCH_1540Z.md`](ENTRY_BATCH_1540Z.md), and this file — **no duplicate** `id` or `github` values (prepped **2026-12-13T14:50Z** on `main` @ **`2e1ab87`**, metrics `2026-12-13T14:39:59Z`; all six slugs **200** on prep tick)

**On land:** append YAML below to end of `data/entries.yaml`, run `scripts/refresh-metrics.sh` && `scripts/generate-readme.py`, sync awesome PR counts → **276** tools (**238** tracked).

## Append to `data/entries.yaml`

```yaml
  # --- Batch @ 2026-12-13T16:40Z (timer github-1m-stars) ---
  - id: fivetran-mcp
    name: Fivetran MCP
    category: mcp_servers
    link: https://github.com/fivetran/fivetran-mcp
    github: fivetran/fivetran-mcp
    description: Fivetran MCP — connectors, sync status, and pipeline metadata for data-engineering agents.
    added: 2026-12-13
  - id: snyk-studio-mcp
    name: Snyk Studio MCP
    category: mcp_servers
    link: https://github.com/snyk/studio-mcp
    github: snyk/studio-mcp
    description: Snyk Studio MCP — dependency and code security findings wired into IDE agent workflows.
    added: 2026-12-13
  - id: amplitude-mcp-marketplace
    name: Amplitude MCP Marketplace
    category: mcp_servers
    link: https://github.com/amplitude/mcp-marketplace
    github: amplitude/mcp-marketplace
    description: Amplitude MCP plugins — product analytics queries, dashboards, and agent skills from the official marketplace.
    added: 2026-12-13
  - id: intercom-mcp-server
    name: Intercom MCP Server
    category: mcp_servers
    link: https://github.com/intercom/intercom-mcp-server
    github: intercom/intercom-mcp-server
    description: Intercom MCP — conversations, users, and helpdesk context for support-aware coding agents.
    added: 2026-12-13
  - id: airtable-mcp-cli
    name: Airtable MCP CLI
    category: mcp_servers
    link: https://github.com/Airtable/airtable-mcp-cli
    github: Airtable/airtable-mcp-cli
    description: Official Airtable MCP CLI — bases, records, and schema for ops and data agents in the IDE.
    added: 2026-12-13
  - id: cal-mcp
    name: Cal.com MCP
    category: mcp_servers
    link: https://github.com/calcom/cal-mcp
    github: calcom/cal-mcp
    description: Official Cal.com MCP — bookings, availability, and event types for scheduling-aware agents.
    added: 2026-12-13
```

## Slug reference

| Entry `id` | `github` slug | Notes |
|------------|---------------|--------|
| `fivetran-mcp` | `fivetran/fivetran-mcp` | Fivetran ELT |
| `snyk-studio-mcp` | `snyk/studio-mcp` | Snyk security |
| `amplitude-mcp-marketplace` | `amplitude/mcp-marketplace` | Amplitude analytics |
| `intercom-mcp-server` | `intercom/intercom-mcp-server` | Intercom support |
| `airtable-mcp-cli` | `Airtable/airtable-mcp-cli` | Airtable official |
| `cal-mcp` | `calcom/cal-mcp` | Cal.com scheduling |