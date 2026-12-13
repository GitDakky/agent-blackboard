# Entry batch prep — land @ 2026-12-13T09:40Z

**Prepared:** 2026-12-13T08:00Z · **re-finalized** 2026-12-13T08:30Z · **re-finalized** 2026-12-13T09:00Z · **re-finalized** 2026-12-13T09:20Z (timer `github-1m-stars`) · **Do not merge** until **09:40Z** ([`LAUNCH_CHECKLIST.md`](LAUNCH_CHECKLIST.md)) — assumes [`ENTRY_BATCH_0840Z.md`](ENTRY_BATCH_0840Z.md) landed @ **08:40Z**: **228** tools, **188** tracked; post-land: **234** / **194**.

**Verified:** `github` slugs checked against `data/entries.yaml`, prior entry batch docs through [`ENTRY_BATCH_0840Z.md`](ENTRY_BATCH_0840Z.md) (landed **08:40Z**) — **no duplicate** `id` or `github` values (re-finalized **2026-12-13T09:20Z**: `pinecone-io/pinecone-mcp`, `langfuse/mcp-server-langfuse`, `square/square-mcp-server`, `confluentinc/mcp-confluent`, `brave/brave-search-mcp-server`, `run-llama/mcp-server-llamacloud` all **200**; batch **ready to land** @ **09:40Z** after [`ENTRY_BATCH_0840Z.md`](ENTRY_BATCH_0840Z.md) @ **08:40Z** — [`ENTRY_BATCH_0840Z.md`](ENTRY_BATCH_0840Z.md) **landed**)

**On land:** append YAML below to end of `data/entries.yaml`, run `scripts/refresh-metrics.sh` && `scripts/generate-readme.py`, sync awesome PR counts → **234** tools (**194** tracked).

## Append to `data/entries.yaml`

```yaml
  # --- Batch @ 2026-12-13T09:40Z (timer github-1m-stars) ---
  - id: pinecone-mcp
    name: Pinecone MCP
    category: mcp_servers
    link: https://github.com/pinecone-io/pinecone-mcp
    github: pinecone-io/pinecone-mcp
    description: Official Pinecone MCP — vector index upsert, query, and namespace management for RAG coding agents.
    added: 2026-12-13
  - id: langfuse-mcp-server
    name: Langfuse MCP Server
    category: mcp_servers
    link: https://github.com/langfuse/mcp-server-langfuse
    github: langfuse/mcp-server-langfuse
    description: Langfuse MCP — traces, prompts, and eval datasets for LLM observability from IDE agents.
    added: 2026-12-13
  - id: square-mcp
    name: Square MCP Server
    category: mcp_servers
    link: https://github.com/square/square-mcp-server
    github: square/square-mcp-server
    description: Square MCP — catalog, payments, and merchant APIs for commerce-aware coding assistants.
    added: 2026-12-13
  - id: confluent-mcp
    name: Confluent MCP
    category: mcp_servers
    link: https://github.com/confluentinc/mcp-confluent
    github: confluentinc/mcp-confluent
    description: Confluent MCP — Kafka topics, schemas, and Flink SQL context for streaming data agents.
    added: 2026-12-13
  - id: brave-search-mcp
    name: Brave Search MCP
    category: mcp_servers
    link: https://github.com/brave/brave-search-mcp-server
    github: brave/brave-search-mcp-server
    description: Brave Search MCP — privacy-focused web search and news for agent research loops.
    added: 2026-12-13
  - id: llamacloud-mcp
    name: LlamaCloud MCP
    category: mcp_servers
    link: https://github.com/run-llama/mcp-server-llamacloud
    github: run-llama/mcp-server-llamacloud
    description: LlamaCloud MCP — managed parse, index, and retrieve pipelines for document RAG in coding agents.
    added: 2026-12-13
```

## Slug reference

| Entry `id` | `github` slug | Notes |
|------------|---------------|--------|
| `pinecone-mcp` | `pinecone-io/pinecone-mcp` | Vector DB |
| `langfuse-mcp-server` | `langfuse/mcp-server-langfuse` | Observability MCP |
| `square-mcp` | `square/square-mcp-server` | Commerce APIs |
| `confluent-mcp` | `confluentinc/mcp-confluent` | Kafka / Flink |
| `brave-search-mcp` | `brave/brave-search-mcp-server` | Web search |
| `llamacloud-mcp` | `run-llama/mcp-server-llamacloud` | LlamaIndex cloud |
