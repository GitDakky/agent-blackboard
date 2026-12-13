# Entry batch prep — land @ 2026-12-13T13:40Z

**Next timer:** **PREP** for **13:40Z** — do not land until then ([`LAUNCH_CHECKLIST.md`](LAUNCH_CHECKLIST.md)).

**Prepared:** 2026-12-13T12:20Z (timer `github-1m-stars`) · assumes [`ENTRY_BATCH_1240Z.md`](ENTRY_BATCH_1240Z.md) **landed** @ **12:40Z**: **252** tools, **214** tracked; post-land: **258** / **220**.

**Verified:** `github` slugs checked against `data/entries.yaml` — **no duplicate** `id` or `github` values (re-verified **2026-12-13T13:30Z** on `main` @ **`43ec090`**, metrics `2026-12-13T13:12:41Z`; all six slugs **200** — **do not land** until **≥13:38Z** / **13:40Z**; **13:30Z** tick **deferred** land to **13:40Z** timer)

**Next after land:** [`ENTRY_BATCH_1440Z.md`](ENTRY_BATCH_1440Z.md) @ **14:40Z**.

**On land:** append YAML below to end of `data/entries.yaml`, run `scripts/refresh-metrics.sh` && `scripts/generate-readme.py`, sync awesome PR counts → **258** tools (**220** tracked).

## Append to `data/entries.yaml`

```yaml
  # --- Batch @ 2026-12-13T13:40Z (timer github-1m-stars) ---
  - id: semgrep-mcp-server
    name: Semgrep MCP
    category: mcp_servers
    link: https://github.com/semgrep/mcp
    github: semgrep/mcp
    description: Semgrep MCP — static analysis rules, supply-chain scans, and findings triage for secure coding agents.
    added: 2026-12-13
  - id: browserstack-mcp-server
    name: BrowserStack MCP Server
    category: mcp_servers
    link: https://github.com/browserstack/mcp-server
    github: browserstack/mcp-server
    description: BrowserStack MCP — automate real-device and desktop browsers for agent-driven QA from the IDE.
    added: 2026-12-13
  - id: pinecone-assistant-mcp
    name: Pinecone Assistant MCP
    category: mcp_servers
    link: https://github.com/pinecone-io/assistant-mcp
    github: pinecone-io/assistant-mcp
    description: Pinecone Assistant MCP — managed RAG assistants, file ingest, and chat over Pinecone hosted indexes.
    added: 2026-12-13
  - id: cloud-run-mcp
    name: Cloud Run MCP
    category: mcp_servers
    link: https://github.com/GoogleCloudPlatform/cloud-run-mcp
    github: GoogleCloudPlatform/cloud-run-mcp
    description: Google Cloud Run MCP — deploy services, inspect revisions, and stream logs for GCP agent workflows.
    added: 2026-12-13
  - id: circleci-mcp-server
    name: CircleCI MCP Server
    category: mcp_servers
    link: https://github.com/CircleCI-Public/mcp-server-circleci
    github: CircleCI-Public/mcp-server-circleci
    description: Official CircleCI MCP — pipelines, workflows, and job logs for CI-aware coding agents.
    added: 2026-12-13
  - id: socket-mcp
    name: Socket MCP
    category: mcp_servers
    link: https://github.com/SocketDev/socket-mcp
    github: SocketDev/socket-mcp
    description: Socket MCP — dependency supply-chain risk, alerts, and SBOM context for agent security reviews.
    added: 2026-12-13
```

## Slug reference

| Entry `id` | `github` slug | Notes |
|------------|---------------|--------|
| `semgrep-mcp-server` | `semgrep/mcp` | Semgrep AppSec MCP |
| `browserstack-mcp-server` | `browserstack/mcp-server` | BrowserStack testing |
| `pinecone-assistant-mcp` | `pinecone-io/assistant-mcp` | Pinecone Assistants |
| `cloud-run-mcp` | `GoogleCloudPlatform/cloud-run-mcp` | GCP Cloud Run |
| `circleci-mcp-server` | `CircleCI-Public/mcp-server-circleci` | CircleCI official |
| `socket-mcp` | `SocketDev/socket-mcp` | Socket supply chain |