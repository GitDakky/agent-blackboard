# Entry batch — landed @ 2026-12-13T00:40Z

**Landed:** 2026-12-13T00:40Z (timer `github-1m-stars`) · **`main`** post-land **180** tools (**140** tracked) · metrics **`2026-12-13T00:41:55Z`**.

**Prepared:** 2026-12-13T00:20Z · **≥1h** after **23:40Z** batch satisfied.

**Verified:** `github` slugs checked against `data/entries.yaml` — **no duplicate** `id` or `github` values. All six repos are vendor-maintained MCP servers.

**On land:** append YAML below to end of `data/entries.yaml`, run `scripts/refresh-metrics.sh` && `scripts/generate-readme.py`, sync awesome PR counts → **180** tools (**140** tracked).

## Append to `data/entries.yaml`

```yaml
  # --- Batch @ 2026-12-13T00:40Z (timer github-1m-stars) ---
  - id: kubernetes-mcp
    name: Kubernetes MCP
    category: mcp_servers
    link: https://github.com/containers/kubernetes-mcp-server
    github: containers/kubernetes-mcp-server
    description: Native Go MCP for Kubernetes and OpenShift — CRUD resources, pod logs, Helm, and Tekton without wrapping kubectl.
    added: 2026-12-13
  - id: mongodb-mcp
    name: MongoDB MCP
    category: mcp_servers
    link: https://github.com/mongodb-js/mongodb-mcp-server
    github: mongodb-js/mongodb-mcp-server
    description: Official MongoDB MCP — query Atlas or self-hosted clusters and run aggregations from coding agents.
    added: 2026-12-13
  - id: grafana-mcp
    name: Grafana MCP
    category: mcp_servers
    link: https://github.com/grafana/mcp-grafana
    github: grafana/mcp-grafana
    description: Official Grafana MCP — dashboards, Prometheus/Loki queries, alerting, and OnCall from IDE agents.
    added: 2026-12-13
  - id: terraform-mcp
    name: Terraform MCP
    category: mcp_servers
    link: https://github.com/hashicorp/terraform-mcp-server
    github: hashicorp/terraform-mcp-server
    description: HashiCorp Terraform MCP — Registry providers/modules, HCP Terraform workspaces, and IaC automation.
    added: 2026-12-13
  - id: datadog-mcp
    name: Datadog MCP
    category: mcp_servers
    link: https://github.com/datadog-labs/mcp-server
    github: datadog-labs/mcp-server
    description: Official Datadog MCP setup — connect agents to logs, metrics, traces, and incidents (hosted `mcp.datadoghq.com`).
    added: 2026-12-13
  - id: atlassian-mcp
    name: Atlassian MCP (Jira)
    category: mcp_servers
    link: https://github.com/atlassian/atlassian-mcp-server
    github: atlassian/atlassian-mcp-server
    description: Official remote MCP for Jira, Confluence, and Bitbucket — search and update work via OAuth from Cursor/Claude.
    added: 2026-12-13
```

## Slug reference

| Entry `id` | `github` slug | Notes |
|------------|---------------|--------|
| `kubernetes-mcp` | `containers/kubernetes-mcp-server` | CNCF/containers; not duplicate of `mcp-kubernetes` elsewhere |
| `mongodb-mcp` | `mongodb-js/mongodb-mcp-server` | Official MongoDB |
| `grafana-mcp` | `grafana/mcp-grafana` | Official Grafana |
| `terraform-mcp` | `hashicorp/terraform-mcp-server` | HashiCorp releases |
| `datadog-mcp` | `datadog-labs/mcp-server` | Client/docs repo; remote endpoint per Datadog docs |
| `atlassian-mcp` | `atlassian/atlassian-mcp-server` | Remote `https://mcp.atlassian.com/v2/mcp` |