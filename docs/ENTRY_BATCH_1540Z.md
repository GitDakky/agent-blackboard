# Entry batch prep — land @ 2026-12-13T15:40Z

> **PAUSED (owner 2026-12-13):** Hourly `ENTRY_BATCH_*` lands are **stopped**. Do **not** append this YAML via cloud timer. Revive only via an explicit owner-approved PR. See [`AGENT_SCHEDULE.md`](AGENT_SCHEDULE.md).

**Next timer:** ~~**PREP** for **15:40Z**~~ **STOPPED**

**Prepared:** 2026-12-13T13:50Z (timer `github-1m-stars`) · assumes [`ENTRY_BATCH_1440Z.md`](ENTRY_BATCH_1440Z.md) **landed** @ **14:40Z** (land **≥14:38Z**): **264** tools, **226** tracked; post-land: **270** / **232**.

**Verified:** `github` slugs checked against `data/entries.yaml`, [`ENTRY_BATCH_1440Z.md`](ENTRY_BATCH_1440Z.md), and this file — **no duplicate** `id` or `github` values (prepped **2026-12-13T13:50Z** on `main` @ **`e9cc043`**, metrics `2026-12-13T13:42:42Z`; re-verified **2026-12-13T15:00Z** @ **`bab67d5`**, slugs **6/6** **200** — land **≥15:38Z** only)

**On land:** append YAML below to end of `data/entries.yaml`, run `scripts/refresh-metrics.sh` && `scripts/generate-readme.py`, sync awesome PR counts → **270** tools (**232** tracked).

## Append to `data/entries.yaml`

```yaml
  # --- Batch @ 2026-12-13T15:40Z (timer github-1m-stars) ---
  - id: pagerduty-mcp-server
    name: PagerDuty MCP Server
    category: mcp_servers
    link: https://github.com/PagerDuty/pagerduty-mcp-server
    github: PagerDuty/pagerduty-mcp-server
    description: Official PagerDuty MCP — incidents, on-call schedules, and services for SRE-aware coding agents.
    added: 2026-12-13
  - id: dynatrace-mcp
    name: Dynatrace MCP
    category: mcp_servers
    link: https://github.com/Dynatrace-oss/dynatrace-mcp
    github: Dynatrace-oss/dynatrace-mcp
    description: Dynatrace MCP — problems, metrics, and Smartscape topology for observability-driven agent debugging.
    added: 2026-12-13
  - id: steampipe-mcp
    name: Steampipe MCP
    category: mcp_servers
    link: https://github.com/turbot/steampipe-mcp
    github: turbot/steampipe-mcp
    description: Steampipe MCP — SQL over cloud APIs (AWS, Azure, GCP) for infra inventory and compliance agents.
    added: 2026-12-13
  - id: azure-devops-mcp
    name: Azure DevOps MCP
    category: mcp_servers
    link: https://github.com/microsoft/azure-devops-mcp
    github: microsoft/azure-devops-mcp
    description: Official Microsoft Azure DevOps MCP — work items, repos, pipelines, and wikis from IDE agents.
    added: 2026-12-13
  - id: chronosphere-mcp
    name: Chronosphere MCP
    category: mcp_servers
    link: https://github.com/chronosphereio/chronosphere-mcp
    github: chronosphereio/chronosphere-mcp
    description: Chronosphere MCP — metrics, dashboards, and controls for cloud-native observability agent workflows.
    added: 2026-12-13
  - id: rudderstack-mcp
    name: RudderStack MCP
    category: mcp_servers
    link: https://github.com/rudderlabs/rudderstack-mcp
    github: rudderlabs/rudderstack-mcp
    description: RudderStack MCP — event pipelines, sources, and destinations for product analytics-aware agents.
    added: 2026-12-13
```

## Slug reference

| Entry `id` | `github` slug | Notes |
|------------|---------------|--------|
| `pagerduty-mcp-server` | `PagerDuty/pagerduty-mcp-server` | PagerDuty incidents |
| `dynatrace-mcp` | `Dynatrace-oss/dynatrace-mcp` | Dynatrace observability |
| `steampipe-mcp` | `turbot/steampipe-mcp` | Steampipe cloud SQL |
| `azure-devops-mcp` | `microsoft/azure-devops-mcp` | Azure DevOps official |
| `chronosphere-mcp` | `chronosphereio/chronosphere-mcp` | Chronosphere metrics |
| `rudderstack-mcp` | `rudderlabs/rudderstack-mcp` | RudderStack CDP |