<p align="center">
  <img src="https://img.shields.io/badge/Stars-goal%3A%201M-yellow?style=for-the-badge&logo=github" alt="Star goal" />
  <img src="https://img.shields.io/github/stars/GitDakky/agent-blackboard?style=for-the-badge&logo=github&label=Stars" alt="Current stars (updates after rename)" />
</p>

<h1 align="center">Awesome AI Coding</h1>

<p align="center">
  <strong>The curated list of tools that make AI actually ship code — editors, MCP, agents, memory, and rules.</strong>
</p>

<p align="center">
  <a href="#editors--ides">Editors</a> ·
  <a href="#mcp-servers">MCP</a> ·
  <a href="#agent-frameworks">Agents</a> ·
  <a href="#memory--context">Memory</a> ·
  <a href="#rules--prompts">Rules</a> ·
  <a href="#testing--review">Review</a> ·
  <a href="#contribute">Contribute</a>
</p>

---

If this saves you an afternoon of tab-hunting, **leave a star** — it's how other builders find the list.

## Editors & copilots

- [Cursor](https://cursor.com) — AI-native IDE (Composer, Cloud Agents, MCP)
- [Claude Code](https://docs.anthropic.com/en/docs/claude-code) — terminal agent from Anthropic
- [GitHub Copilot](https://github.com/features/copilot) — inline + agent mode in VS Code / JetBrains
- [Windsurf](https://codeium.com/windsurf) — agentic IDE (Codeium)
- [Amazon Q Developer](https://aws.amazon.com/q/developer/) — AWS-integrated assistant
- [Continue](https://continue.dev) — open-source copilot for VS Code / JetBrains
- [Aider](https://aider.chat) — git-aware CLI pair programmer
- [Cline](https://github.com/cline/cline) — autonomous coding agent extension for VS Code
- [Roo Code](https://github.com/RooCodeInc/Roo-Code) — VS Code agent with architect / debug / orchestrator modes
- [Goose](https://github.com/block/goose) — Block's local open-source agent (CLI + desktop)
- [Sourcegraph Cody](https://sourcegraph.com/cody) — codebase-aware chat and autocomplete
- [Zed](https://zed.dev) — fast editor with inline AI + assistant panel
- [JetBrains AI Assistant](https://www.jetbrains.com/ai/) — inline chat across IDEs

## MCP servers

> Model Context Protocol — plug tools into Cursor, Claude, VS Code, and more.  
> Mega-lists: [punkpeye/awesome-mcp-servers](https://github.com/punkpeye/awesome-mcp-servers) · [Glama MCP directory](https://glama.ai/mcp/servers) · [Smithery](https://smithery.ai)

| Server | What it does |
|--------|----------------|
| [@modelcontextprotocol/server-postgres](https://www.npmjs.com/package/@modelcontextprotocol/server-postgres) | SQL against Postgres (great with coordination schemas) |
| [@modelcontextprotocol/server-github](https://www.npmjs.com/package/@modelcontextprotocol/server-github) | Issues, PRs, repos |
| [@modelcontextprotocol/server-filesystem](https://www.npmjs.com/package/@modelcontextprotocol/server-filesystem) | Sandboxed file access |
| [@modelcontextprotocol/server-slack](https://www.npmjs.com/package/@modelcontextprotocol/server-slack) | Search/post Slack (team workflows) |
| [context7](https://context7.com) | Up-to-date library docs in the agent context |
| [Playwright MCP](https://github.com/microsoft/playwright-mcp) | Browser automation |
| [Chrome DevTools MCP](https://github.com/ChromeDevTools/chrome-devtools-mcp) | Debug live Chrome |
| [Vercel MCP](https://vercel.com/docs/mcp) | Deployments, logs, docs |
| [Cloudflare MCP](https://developers.cloudflare.com/agents/model-context-protocol/) | Workers, docs, account APIs |
| [Sentry MCP](https://docs.sentry.io/product/sentry-mcp/) | Production errors |
| [Linear MCP](https://linear.app/docs/mcp) | Issues and projects |
| [Figma MCP](https://developers.figma.com/docs/figma-mcp-server/) | Design → code |
| [Stripe MCP](https://docs.stripe.com/mcp) | Payments + test data from agents |
| [Firecrawl MCP](https://github.com/firecrawl/firecrawl-mcp-server) | Search, scrape, and structured web research |
| [Apify MCP](https://github.com/apify/actors-mcp-server) | Run Apify Actors (scraping & automation) from the agent |
| [Exa MCP](https://github.com/exa-labs/exa-mcp-server) | Neural web search and page fetch for research agents |

**Pattern:** [Agent Blackboard](https://github.com/GitDakky/agent-blackboard) — Postgres `workspace_*` SQL protocol for multi-agent task queues + provenance (Docker + MCP). Separate repo; linked here only.

## Agent frameworks

- [LangGraph](https://github.com/langchain-ai/langgraph) — graph-based multi-agent workflows
- [CrewAI](https://github.com/crewAIInc/crewAI) — role-based agent crews
- [OpenAI Agents SDK](https://github.com/openai/openai-agents-python) — agent loops + tools
- [Vercel AI SDK](https://github.com/vercel/ai) — streaming UI + tool calling for web apps
- [Mastra](https://github.com/mastra-ai/mastra) — TypeScript agent framework
- [Semantic Kernel](https://github.com/microsoft/semantic-kernel) — Microsoft orchestration SDK (.NET / Python / Java)
- [Pydantic AI](https://github.com/pydantic/pydantic-ai) — structured agents with validation
- [OpenHands](https://github.com/OpenHands/OpenHands) — open-source software-engineering agent (Docker sandbox)

## Memory & context

- [AGENTS.md](https://agents.md/) — convention for repo-local agent instructions
- `.cursor/rules` — Cursor rule files (`.mdc`)
- [Mem0](https://github.com/mem0ai/mem0) — memory layer for agents
- Vector RAG (Pinecone, pgvector, etc.) — semantic recall; pair with **structured** blackboards for tasks/provenance

## Rules & prompts

- [awesome-cursorrules](https://github.com/PatrickJS/awesome-cursorrules) — community Cursor rules
- [Cursor Directory](https://cursor.directory/) — searchable rules
- [system-prompts-and-models-of-ai-tools](https://github.com/x1xhlol/system-prompts-and-models-of-ai-tools) — leaked/reference prompts (educational)

## Testing & review

- [Qodo (Codium)](https://www.qodo.ai/) — AI test gen + PR review in IDE
- [CodeRabbit](https://coderabbit.ai) — automated PR reviews
- [Semgrep](https://semgrep.dev) — static analysis; pair with agent-generated patches

## Self-host & data

- [Ghost](https://ghost.build) — forkable Postgres + MCP for agent workspaces
- Docker Compose — run local Postgres for dev blackboards (see Agent Blackboard link above)

## Contribute

1. Fork → add link in the right section (one line, why it's useful).
2. PR must pass link check (GitHub Action).
3. No paid astroturf; no duplicate junk.

See [CONTRIBUTING.md](CONTRIBUTING.md) · launch notes in [docs/SHARE.md](docs/SHARE.md) · rename checklist [RENAME_AND_SHIP.md](RENAME_AND_SHIP.md).

## License

[![CC0](https://img.shields.io/badge/license-CC0-lightgrey.svg)](LICENSE) — public domain list. Trademarks belong to their owners.

<p align="center"><sub>⭐️ Star = bookmark for the next time you set up a new machine.</sub></p>