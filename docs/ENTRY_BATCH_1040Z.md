# Entry batch prep — land @ 2026-12-13T10:40Z

**Prepared:** 2026-12-13T09:00Z · **finalized** 2026-12-13T09:30Z · **re-finalized** 2026-12-13T10:00Z · **re-finalized** 2026-12-13T10:20Z · **landed** 2026-12-13T10:40Z (timer `github-1m-stars`) — **240** tools, **200** tracked; metrics `2026-12-13T10:42:22Z` · ~~Do not merge until **10:40Z**~~ ([`LAUNCH_CHECKLIST.md`](LAUNCH_CHECKLIST.md)) — assumes [`ENTRY_BATCH_0940Z.md`](ENTRY_BATCH_0940Z.md) landed @ **09:40Z**: **234** tools, **194** tracked; post-land: **240** / **200**.

**Verified:** `github` slugs checked against `data/entries.yaml`, prior entry batch docs through [`ENTRY_BATCH_0940Z.md`](ENTRY_BATCH_0940Z.md) (landed **09:40Z**) — **no duplicate** `id` or `github` values (re-finalized **2026-12-13T10:20Z**: `elevenlabs/elevenlabs-mcp`, `docker/mcp-registry`, `sanity-io/sanity-mcp-server`, `supadata-ai/mcp`, `qdrant/mcp-server-qdrant`, `chroma-core/chroma-mcp` all **200**; metrics `2026-12-13T10:22:12Z`; batch **ready to land** @ **10:40Z** on `main` @ **`22387ef`**)

**On land:** append YAML below to end of `data/entries.yaml`, run `scripts/refresh-metrics.sh` && `scripts/generate-readme.py`, sync awesome PR counts → **240** tools (**200** tracked).

## Append to `data/entries.yaml`

```yaml
  # --- Batch @ 2026-12-13T10:40Z (timer github-1m-stars) ---
  - id: elevenlabs-mcp
    name: ElevenLabs MCP
    category: mcp_servers
    link: https://github.com/elevenlabs/elevenlabs-mcp
    github: elevenlabs/elevenlabs-mcp
    description: Official ElevenLabs MCP — voices, text-to-speech, and dubbing tools for multimodal coding agents.
    added: 2026-12-13
  - id: docker-mcp-registry
    name: Docker MCP Registry
    category: mcp_servers
    link: https://github.com/docker/mcp-registry
    github: docker/mcp-registry
    description: Docker MCP Registry — discover, pull, and wire containerized MCP servers for local agent stacks.
    added: 2026-12-13
  - id: sanity-mcp
    name: Sanity MCP Server
    category: mcp_servers
    link: https://github.com/sanity-io/sanity-mcp-server
    github: sanity-io/sanity-mcp-server
    description: Official Sanity MCP — GROQ queries, schema, and content mutations for headless CMS agent workflows.
    added: 2026-12-13
  - id: supadata-mcp
    name: Supadata MCP
    category: mcp_servers
    link: https://github.com/supadata-ai/mcp
    github: supadata-ai/mcp
    description: Supadata MCP — YouTube, web, and transcript extract APIs for research-heavy coding agents.
    added: 2026-12-13
  - id: qdrant-mcp-server
    name: Qdrant MCP Server
    category: mcp_servers
    link: https://github.com/qdrant/mcp-server-qdrant
    github: qdrant/mcp-server-qdrant
    description: Official Qdrant MCP — vector collections, upsert, and similarity search for RAG agent loops.
    added: 2026-12-13
  - id: chroma-mcp
    name: Chroma MCP
    category: mcp_servers
    link: https://github.com/chroma-core/chroma-mcp
    github: chroma-core/chroma-mcp
    description: Official Chroma MCP — embed, index, and query local or hosted vector stores from IDE agents.
    added: 2026-12-13
```

## Slug reference

| Entry `id` | `github` slug | Notes |
|------------|---------------|--------|
| `elevenlabs-mcp` | `elevenlabs/elevenlabs-mcp` | Voice / TTS MCP |
| `docker-mcp-registry` | `docker/mcp-registry` | MCP container catalog |
| `sanity-mcp` | `sanity-io/sanity-mcp-server` | Headless CMS |
| `supadata-mcp` | `supadata-ai/mcp` | Transcript / web extract |
| `qdrant-mcp-server` | `qdrant/mcp-server-qdrant` | Qdrant official MCP |
| `chroma-mcp` | `chroma-core/chroma-mcp` | Chroma official MCP |