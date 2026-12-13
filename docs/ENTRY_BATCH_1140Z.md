# Entry batch prep — land @ 2026-12-13T11:40Z

**Status:** **LANDED** on `main` @ timer **11:40Z** — **246** tools, **208** tracked (metrics `2026-12-13T11:49:02Z`; +2 tracked vs doc estimate from Links fix @ **`21ed287`**).

**Prepared:** 2026-12-13T10:00Z · **finalized** 2026-12-13T10:30Z · **re-finalized** 2026-12-13T11:00Z · **re-finalized** 2026-12-13T11:20Z (timer `github-1m-stars`) · assumes [`ENTRY_BATCH_1040Z.md`](ENTRY_BATCH_1040Z.md) landed @ **10:40Z**: **240** tools, **200** tracked; post-land: **246** / **208**.

**Verified:** `github` slugs checked against `data/entries.yaml`, prior entry batch docs through [`ENTRY_BATCH_1040Z.md`](ENTRY_BATCH_1040Z.md) (landed **10:40Z**) — **no duplicate** `id` or `github` values (re-finalized **2026-12-13T11:20Z** on `main` @ **`c941629`**, metrics `2026-12-13T11:12:13Z`; `zilliztech/mcp-server-milvus`, `weaviate/mcp-server-weaviate`, `posthog/mcp`, `deepgram/mcp`, `tinybirdco/mcp-tinybird`, `axiomhq/mcp-server-axiom` all **200**; batch **ready to land** @ **11:40Z**)

**On land:** append YAML below to end of `data/entries.yaml`, run `scripts/refresh-metrics.sh` && `scripts/generate-readme.py`, sync awesome PR counts → **246** tools (**206** tracked).

## Append to `data/entries.yaml`

```yaml
  # --- Batch @ 2026-12-13T11:40Z (timer github-1m-stars) ---
  - id: milvus-mcp-server
    name: Milvus MCP Server
    category: mcp_servers
    link: https://github.com/zilliztech/mcp-server-milvus
    github: zilliztech/mcp-server-milvus
    description: Official Milvus MCP — collections, insert, and vector search for large-scale RAG agent backends.
    added: 2026-12-13
  - id: weaviate-mcp-server
    name: Weaviate MCP Server
    category: mcp_servers
    link: https://github.com/weaviate/mcp-server-weaviate
    github: weaviate/mcp-server-weaviate
    description: Weaviate MCP — schema, hybrid search, and generative RAG queries from IDE coding agents.
    added: 2026-12-13
  - id: posthog-mcp
    name: PostHog MCP
    category: mcp_servers
    link: https://github.com/posthog/mcp
    github: posthog/mcp
    description: PostHog MCP — product analytics, feature flags, and session replay context for agent-driven shipping loops.
    added: 2026-12-13
  - id: deepgram-mcp
    name: Deepgram MCP
    category: mcp_servers
    link: https://github.com/deepgram/mcp
    github: deepgram/mcp
    description: Deepgram MCP — speech-to-text, text-to-speech, and audio intelligence tools for multimodal coding agents.
    added: 2026-12-13
  - id: tinybird-mcp
    name: Tinybird MCP
    category: mcp_servers
    link: https://github.com/tinybirdco/mcp-tinybird
    github: tinybirdco/mcp-tinybird
    description: Tinybird MCP — real-time analytics pipes and SQL endpoints for data-heavy agent workflows.
    added: 2026-12-13
  - id: axiom-mcp
    name: Axiom MCP
    category: mcp_servers
    link: https://github.com/axiomhq/mcp-server-axiom
    github: axiomhq/mcp-server-axiom
    description: Axiom MCP — log search, datasets, and observability queries for debugging agent runs from the IDE.
    added: 2026-12-13
```

## Slug reference

| Entry `id` | `github` slug | Notes |
|------------|---------------|--------|
| `milvus-mcp-server` | `zilliztech/mcp-server-milvus` | Milvus vector DB |
| `weaviate-mcp-server` | `weaviate/mcp-server-weaviate` | Weaviate official MCP |
| `posthog-mcp` | `posthog/mcp` | Product analytics |
| `deepgram-mcp` | `deepgram/mcp` | Speech APIs |
| `tinybird-mcp` | `tinybirdco/mcp-tinybird` | Real-time analytics |
| `axiom-mcp` | `axiomhq/mcp-server-axiom` | Log observability |