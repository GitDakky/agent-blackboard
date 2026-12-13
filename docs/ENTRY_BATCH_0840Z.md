# Entry batch prep — land @ 2026-12-13T08:40Z

**Prepared:** 2026-12-13T07:00Z · **re-finalized** 2026-12-13T07:30Z · **re-finalized** 2026-12-13T08:00Z (timer `github-1m-stars`) · **Do not merge** until **08:40Z** ([`LAUNCH_CHECKLIST.md`](LAUNCH_CHECKLIST.md)) — assumes [`ENTRY_BATCH_0740Z.md`](ENTRY_BATCH_0740Z.md) landed @ **07:40Z**: **222** tools, **182** tracked; post-land: **228** / **188**.

**Verified:** `github` slugs checked against `data/entries.yaml`, prior entry batch docs through [`ENTRY_BATCH_0740Z.md`](ENTRY_BATCH_0740Z.md) (landed **07:40Z**) — **no duplicate** `id` or `github` values (re-finalized **2026-12-13T08:00Z**: `keephq/keep`, `GitGuardian/ggmcp`, `mem0ai/mem0-mcp`, `e2b-dev/mcp-server`, `tavily-ai/tavily-mcp`, `browserless/browserless-mcp` all **200**; batch **ready to land** @ **08:40Z** after [`ENTRY_BATCH_0740Z.md`](ENTRY_BATCH_0740Z.md) @ **07:40Z** — [`ENTRY_BATCH_0740Z.md`](ENTRY_BATCH_0740Z.md) **landed**)

**On land:** append YAML below to end of `data/entries.yaml`, run `scripts/refresh-metrics.sh` && `scripts/generate-readme.py`, sync awesome PR counts → **228** tools (**188** tracked).

## Append to `data/entries.yaml`

```yaml
  # --- Batch @ 2026-12-13T08:40Z (timer github-1m-stars) ---
  - id: keep-mcp
    name: Keep MCP
    category: mcp_servers
    link: https://github.com/keephq/keep
    github: keephq/keep
    description: Keep open-source alert management MCP — incidents, workflows, and on-call context for coding agents.
    added: 2026-12-13
  - id: gitguardian-ggmcp
    name: GitGuardian MCP
    category: mcp_servers
    link: https://github.com/GitGuardian/ggmcp
    github: GitGuardian/ggmcp
    description: GitGuardian secrets-detection MCP — scan repos and diffs for leaked credentials from IDE agents.
    added: 2026-12-13
  - id: mem0-mcp
    name: Mem0 MCP
    category: mcp_servers
    link: https://github.com/mem0ai/mem0-mcp
    github: mem0ai/mem0-mcp
    description: Official Mem0 MCP — long-term agent memory CRUD and search for multi-session coding assistants.
    added: 2026-12-13
  - id: e2b-mcp-server
    name: E2B MCP Server
    category: mcp_servers
    link: https://github.com/e2b-dev/mcp-server
    github: e2b-dev/mcp-server
    description: E2B cloud sandbox MCP — spin up isolated runtimes, exec, and file IO for agent tool loops.
    added: 2026-12-13
  - id: tavily-mcp
    name: Tavily MCP
    category: mcp_servers
    link: https://github.com/tavily-ai/tavily-mcp
    github: tavily-ai/tavily-mcp
    description: Official Tavily MCP — real-time web search and extract tuned for LLM agents and research flows.
    added: 2026-12-13
  - id: browserless-mcp
    name: Browserless MCP
    category: mcp_servers
    link: https://github.com/browserless/browserless-mcp
    github: browserless/browserless-mcp
    description: Browserless MCP — headless Chrome automation, PDF/screenshot, and scrape tools for coding agents.
    added: 2026-12-13
```

## Slug reference

| Entry `id` | `github` slug | Notes |
|------------|---------------|--------|
| `keep-mcp` | `keephq/keep` | Keep alerts / workflows |
| `gitguardian-ggmcp` | `GitGuardian/ggmcp` | Secrets scanning |
| `mem0-mcp` | `mem0ai/mem0-mcp` | Mem0 official |
| `e2b-mcp-server` | `e2b-dev/mcp-server` | E2B sandboxes |
| `tavily-mcp` | `tavily-ai/tavily-mcp` | Tavily search MCP |
| `browserless-mcp` | `browserless/browserless-mcp` | Headless browser |
