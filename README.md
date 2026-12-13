<p align="center">
  <img src="https://img.shields.io/badge/Stars-goal%3A%201M-yellow?style=for-the-badge&logo=github" alt="Star goal" />
  <img src="https://img.shields.io/github/stars/GitDakky/agent-blackboard?style=for-the-badge&logo=github&label=Stars" alt="Current stars" />
</p>

<h1 align="center">Awesome AI Coding</h1>

<p align="center">
  <strong>The curated, <em>daily-refreshed</em> list of tools that make AI actually ship code — assistants, agents, frameworks, MCP, memory, and rules.</strong>
</p>

<p align="center">
  <a href="LEADERBOARD.md">Leaderboard</a> ·
  <a href="DAILY_REFRESH.md">Daily refresh</a> ·
  <a href="#personal-assistant-agents">Assistants</a> ·
  <a href="#commercial-coding-agents">Commercial</a> ·
  <a href="#oss-coding-agents">OSS agents</a> ·
  <a href="#agent-frameworks">Frameworks</a> ·
  <a href="#mcp-servers">MCP</a> ·
  <a href="#contribute">Contribute</a>
</p>

---

**Temporal list:** every entry has an **Added** date; GitHub **Stars** and **Trend** (↑→↓) refresh **once daily at 06:15 UTC** from [`data/metrics.json`](data/metrics.json) (see [DAILY_REFRESH.md](DAILY_REFRESH.md) · [docs/AGENT_SCHEDULE.md](docs/AGENT_SCHEDULE.md)). **Source of truth:** [`data/entries.yaml`](data/entries.yaml).

**Last metrics refresh:** 2026-12-13T14:39:59Z · **264** entries · **226** tracked GitHub repos.

If this saves you an afternoon of tab-hunting, **leave a star** — it's how other builders find the list.

## Personal & assistant agents
General assistants (open web or closed) useful for coding-adjacent work — research, specs, refactors, shell one-liners.
| Name | Stars | Added | Trend | Link | Notes |
|------|------:|-------|:-----:|------|-------|
| [Open WebUI](https://github.com/open-webui/open-webui) | 160,959 | 2026-12-12 | ↑ | https://github.com/open-webui/open-webui | Self-hosted chat UI for local and remote models — team assistant behind your firewall. |
| [LobeChat](https://github.com/lobehub/lobe-chat) | 86,641 | 2026-12-12 | ↑ | https://github.com/lobehub/lobe-chat | Open-source multi-provider chat shell with plugins and MCP-friendly workflows. |
| [Ultravox](https://github.com/fixie-ai/ultravox) | 4,591 | 2026-12-12 | → | https://github.com/fixie-ai/ultravox | Open multimodal speech LLM stack — voice pair-programming and hands-free coding assistant prototypes. |
| [ChatGPT](https://chatgpt.com) | — | 2026-12-12 | — | https://chatgpt.com | OpenAI general assistant; Advanced/Data analysis modes for spreadsheets and lightweight codegen. |
| [Claude (web)](https://claude.ai) | — | 2026-12-12 | — | https://claude.ai | Anthropic assistant; long context for architecture reviews and doc-heavy refactors (pairs with Claude Code). |
| [DeepSeek Chat](https://chat.deepseek.com) | — | 2026-12-12 | — | https://chat.deepseek.com | Strong reasoning/chat for algorithmic questions and code explanation (check data residency policies). |
| [Google Gemini](https://gemini.google.com) | — | 2026-12-12 | — | https://gemini.google.com | Google multimodal assistant; IDE integrations via Gemini Code Assist. |
| [Grok Bot (xAI)](https://grok.com) | — | 2026-12-12 | — | https://grok.com | xAI assistant with real-time X/web context; strong for quick coding Q&A and script drafts. |
| [Le Chat (Mistral)](https://chat.mistral.ai) | — | 2026-12-12 | — | https://chat.mistral.ai | Mistral-hosted chat; good for EU-friendly deployments and open-weight model family context. |
| [Meta AI](https://www.meta.ai) | — | 2026-12-12 | — | https://www.meta.ai | Meta assistant across WhatsApp, Instagram, and web; handy for informal prototyping questions. |
| [Microsoft Copilot](https://copilot.microsoft.com) | — | 2026-12-12 | — | https://copilot.microsoft.com | General Microsoft assistant; surfaces in Edge, Windows, and M365 for drafting and explanations. |
| [Perplexity](https://www.perplexity.ai) | — | 2026-12-12 | — | https://www.perplexity.ai | Cited web answers — fast library/API research before you paste into your agent IDE. |
| [Phind](https://www.phind.com) | — | 2026-12-12 | — | https://www.phind.com | Developer-focused search + chat with cited Stack Overflow and docs snippets. |
| [Pi](https://pi.ai) | — | 2026-12-12 | — | https://pi.ai | Inflection conversational assistant; lighter-weight brainstorming partner. |
| [Poe](https://poe.com) | — | 2026-12-12 | — | https://poe.com | Multi-model chat hub — compare coding answers across providers in one UI. |
| [You.com](https://you.com) | — | 2026-12-12 | — | https://you.com | Search-first AI with coding mode and live web results. |

## Commercial coding agents
Closed or hosted products whose primary job is shipping code in your repo.
| Name | Stars | Added | Trend | Link | Notes |
|------|------:|-------|:-----:|------|-------|
| [Codegen](https://codegen.com) | 518 | 2026-12-12 | → | https://codegen.com | Team coding agents in Slack/IDE — repo-wide refactors and PRs with enterprise guardrails. |
| [Amazon Q Developer](https://aws.amazon.com/q/developer/) | — | 2026-12-12 | — | https://aws.amazon.com/q/developer/ | AWS-aware coding agent — transforms, IaC, and IDE chat. |
| [Augment Code](https://www.augmentcode.com) | — | 2026-12-12 | — | https://www.augmentcode.com | Context-rich agent for large enterprise codebases — VS Code and JetBrains. |
| [BLACKBOX AI](https://www.blackbox.ai) | — | 2026-12-12 | — | https://www.blackbox.ai | Multi-model coding chat with IDE plugins and fast code search. |
| [Bolt.new](https://bolt.new) | — | 2026-12-12 | — | https://bolt.new | StackBlitz in-browser agent — scaffold, edit, and deploy web apps in one tab. |
| [Cursor](https://cursor.com) | — | 2026-12-12 | — | https://cursor.com | AI-native IDE — Composer, Cloud Agents, rules, and MCP. |
| [Devin](https://devin.ai) | — | 2026-12-12 | — | https://devin.ai | Cognition autonomous software engineer — async tasks on real repos. |
| [Factory](https://www.factory.ai) | — | 2026-12-12 | — | https://www.factory.ai | Droid agents for issue → PR automation on enterprise repos. |
| [GitHub Copilot (agent mode)](https://github.com/features/copilot) | — | 2026-12-12 | — | https://github.com/features/copilot | Inline completion plus agentic editing in VS Code, JetBrains, and github.com. |
| [Google Jules](https://jules.google) | — | 2026-12-12 | — | https://jules.google | Google async coding agent for GitHub repos (waitlist / limited GA). |
| [JetBrains Junie](https://www.jetbrains.com/junie/) | — | 2026-12-12 | — | https://www.jetbrains.com/junie/ | Agentic assistant across JetBrains IDEs with project-aware context. |
| [Lovable](https://lovable.dev) | — | 2026-12-12 | — | https://lovable.dev | Prompt-to-product builder with GitHub sync and Supabase integration. |
| [Poolside](https://poolside.ai) | — | 2026-12-12 | — | https://poolside.ai | Foundation-model lab building coding agents for enterprises. |
| [Replit Agent](https://replit.com/ai) | — | 2026-12-12 | — | https://replit.com/ai | Full-stack agent inside Replit workspaces with deploy loop. |
| [Sourcegraph Cody](https://sourcegraph.com/cody) | — | 2026-12-12 | — | https://sourcegraph.com/cody | Codebase-aware chat, search, and autocomplete for large monorepos. |
| [Tabnine](https://www.tabnine.com) | — | 2026-12-12 | — | https://www.tabnine.com | Team copilot with private model / air-gapped options. |
| [Trae](https://www.trae.ai) | — | 2026-12-12 | — | https://www.trae.ai | ByteDance AI IDE — agentic builder mode with repo context and multi-file edits. |
| [Warp Agent Mode](https://www.warp.dev) | — | 2026-12-12 | — | https://www.warp.dev | Terminal-native agent for shell and repo workflows. |
| [Windsurf](https://windsurf.com) | — | 2026-12-12 | — | https://windsurf.com | Codeium agentic IDE with flows and deep editor integration. |
| [v0 (Vercel)](https://v0.dev) | — | 2026-12-12 | — | https://v0.dev | Generative UI and full-stack app builder from prompts — React/Tailwind export. |

## Open-source coding agents
Self-hostable or local agents that edit repos, run terminals, and open PRs.
| Name | Stars | Added | Trend | Link | Notes |
|------|------:|-------|:-----:|------|-------|
| [Auto-GPT](https://github.com/Significant-Gravitas/Auto-GPT) | 188,490 | 2026-12-12 | ↑ | https://github.com/Significant-Gravitas/Auto-GPT | Pioneer autonomous agent stack — task loops, plugins, and benchmarks that shaped the coding-agent era. |
| [OpenAI Codex (CLI)](https://github.com/openai/codex) | 138,200 | 2026-12-12 | ↑ | https://github.com/openai/codex | OpenAI terminal coding agent — local repo edits, tests, and PR flows from the shell. |
| [browser-use](https://github.com/browser-use/browser-use) | 123,357 | 2026-12-12 | ↑ | https://github.com/browser-use/browser-use | Browser automation for computer-use agents; pairs with Playwright MCP and IDE agents. |
| [OpenHands](https://github.com/OpenHands/OpenHands) | 95,468 | 2026-12-12 | ↑ | https://github.com/OpenHands/OpenHands | Docker-sandboxed software engineering agent (formerly OpenDevin). |
| [Cline](https://github.com/cline/cline) | 72,221 | 2026-12-12 | ↑ | https://github.com/cline/cline | Autonomous VS Code agent with human-in-the-loop approvals. |
| [MetaGPT](https://github.com/geekan/MetaGPT) | 71,636 | 2026-12-12 | ↑ | https://github.com/geekan/MetaGPT | Multi-role software company sim — PM, architect, and dev agents shipping a repo from one prompt. |
| [Open Interpreter](https://github.com/openinterpreter/openinterpreter) | 69,066 | 2026-12-12 | ↑ | https://github.com/openinterpreter/openinterpreter | Local coding agent for open models (Rust rewrite; Python fork community-maintained). |
| [Goose](https://github.com/block/goose) | 57,591 | 2026-12-12 | ↑ | https://github.com/block/goose | Extensible local agent — install, run, edit, test via MCP (Block / ACP ecosystem). |
| [GPT Engineer](https://github.com/gpt-engineer-org/gpt-engineer) | 54,915 | 2026-12-12 | ↓ | https://github.com/gpt-engineer-org/gpt-engineer | Prompt-to-repo scaffold generator — good for greenfield spikes. |
| [Aider](https://aider.chat) | 50,456 | 2026-12-12 | ↑ | https://aider.chat | Git-aware CLI pair programmer — best-in-class for terminal + repo maps. |
| [Continue (CLI agent)](https://github.com/continuedev/continue) | 36,667 | 2026-12-12 | ↑ | https://github.com/continuedev/continue | Open-source copilot core — IDE extensions plus headless agent flows. |
| [Tabby (self-hosted copilot)](https://github.com/TabbyML/tabby) | 33,938 | 2026-12-12 | ↓ | https://github.com/TabbyML/tabby | Self-hosted code completion server — pair with your own chat agent. |
| [Kilo Code](https://github.com/Kilo-Org/kilocode) | 28,297 | 2026-12-12 | ↑ | https://github.com/Kilo-Org/kilocode | VS Code autonomous agent (Cline lineage) with orchestration modes and MCP tool use. |
| [Roo Code](https://github.com/RooCodeInc/Roo-Code) | 24,221 | 2026-12-12 | ↓ | https://github.com/RooCodeInc/Roo-Code | VS Code agent modes — architect, coder, debugger, orchestrator. |
| [SWE-agent](https://github.com/SWE-agent/SWE-agent) | 20,972 | 2026-12-12 | → | https://github.com/SWE-agent/SWE-agent | Research-grade agent for GitHub issue resolution benchmarks. |
| [Agent Zero](https://github.com/agent0ai/agent-zero) | 20,113 | 2026-12-12 | ↑ | https://github.com/agent0ai/agent-zero | Personal generalist agent framework with tool use and delegation. |
| [Eliza](https://github.com/elizaOS/eliza) | 19,983 | 2026-12-12 | ↑ | https://github.com/elizaOS/eliza | TypeScript agent OS — plugin ecosystem for chat bots that can read repos and run integrations. |
| [Devika](https://github.com/stitionai/devika) | 19,544 | 2026-12-12 | ↓ | https://github.com/stitionai/devika | OSS autonomous software engineer — planning, search, and multi-step implementation loops. |
| [Plandex](https://github.com/plandex-ai/plandex) | 15,936 | 2026-12-12 | ↓ | https://github.com/plandex-ai/plandex | Long-horizon terminal agent for large features with planning passes. |
| [OpenCode](https://github.com/opencode-ai/opencode) | 13,956 | 2026-12-12 | ↑ | https://github.com/opencode-ai/opencode | Terminal UI coding agent with provider-agnostic model routing. |
| [Sweep](https://github.com/sweepai/sweep) | 7,698 | 2026-12-12 | → | https://github.com/sweepai/sweep | OSS GitHub agent that turns issues into draft PRs with tests. |
| [ForgeCode](https://github.com/antinomyhq/forge) | 7,644 | 2026-12-12 | → | https://github.com/antinomyhq/forge | Rust-native terminal coding agent with workflow recipes. |
| [TaskWeaver](https://github.com/microsoft/TaskWeaver) | 6,152 | 2026-12-12 | → | https://github.com/microsoft/TaskWeaver | Microsoft code-first agent for data analysis and repo automation via composable plugins. |
| [Mentat](https://github.com/AbanteAI/archive-old-cli-mentat) | 2,533 | 2026-12-12 | new | https://github.com/AbanteAI/archive-old-cli-mentat | Terminal agent focused on coordinated multi-file edits (upstream repo archived). |
| [Amazon Q CLI (open components)](https://github.com/aws/amazon-q-developer-cli) | 1,985 | 2026-12-12 | ↓ | https://github.com/aws/amazon-q-developer-cli | Local CLI pieces for Amazon Q Developer — scriptable agent hooks. |

## Agent frameworks
Libraries to build multi-step agents, graphs, and tool loops (bring your own IDE).
| Name | Stars | Added | Trend | Link | Notes |
|------|------:|-------|:-----:|------|-------|
| [n8n AI agents](https://github.com/n8n-io/n8n) | 214,031 | 2026-12-12 | ↑ | https://github.com/n8n-io/n8n | Workflow automation with LangChain agent nodes — ops + code glue. |
| [Dify](https://github.com/langgenius/dify) | 162,965 | 2026-12-12 | ↑ | https://github.com/langgenius/dify | Visual LLM app builder — agents, RAG, and workflow orchestration with self-host option. |
| [LangChain](https://github.com/langchain-ai/langchain) | 150,736 | 2026-12-12 | ↑ | https://github.com/langchain-ai/langchain | Broad orchestration toolkit — chains, retrievers, and agent abstractions. |
| [RAGFlow](https://github.com/infiniflow/ragflow) | 95,492 | 2026-12-12 | ↑ | https://github.com/infiniflow/ragflow | Deep-document RAG engine — chunk repos and docs for codegen assistants and agent tools. |
| [DeerFlow](https://github.com/bytedance/deer-flow) | 86,406 | 2026-12-12 | ↑ | https://github.com/bytedance/deer-flow | ByteDance deep-research + coding workflow framework; multi-agent graphs for specs and implementation. |
| [LiteLLM](https://github.com/BerriAI/litellm) | 65,027 | 2026-12-12 | ↑ | https://github.com/BerriAI/litellm | OpenAI-compatible gateway across 100+ LLM providers — essential glue for agent toolchains. |
| [AutoGen](https://github.com/microsoft/autogen) | 61,997 | 2026-12-12 | ↑ | https://github.com/microsoft/autogen | Microsoft multi-agent conversation framework (AgentChat, Studio). |
| [CrewAI](https://github.com/crewAIInc/crewAI) | 61,821 | 2026-12-12 | ↑ | https://github.com/crewAIInc/crewAI | Role-based crews with tasks, tools, and memory. |
| [Flowise](https://github.com/FlowiseAI/Flowise) | 55,614 | 2026-12-12 | ↑ | https://github.com/FlowiseAI/Flowise | Low-code visual builder for LangChain-style flows. |
| [LlamaIndex](https://github.com/run-llama/llama_index) | 53,245 | 2026-12-12 | ↑ | https://github.com/run-llama/llama_index | Data-aware agents and RAG pipelines for document-heavy codebases. |
| [LangGraph](https://github.com/langchain-ai/langgraph) | 46,264 | 2026-12-12 | ↑ | https://github.com/langchain-ai/langgraph | Graph-based durable multi-agent workflows with checkpoints. |
| [Agno](https://github.com/agno-agi/agno) | 43,486 | 2026-12-12 | ↑ | https://github.com/agno-agi/agno | Fast Python agent framework with multi-agent teams and storage. |
| [DSPy](https://github.com/stanfordnlp/dspy) | 39,505 | 2026-12-12 | ↑ | https://github.com/stanfordnlp/dspy | Programming — not prompting — for optimizable LM pipelines. |
| [Langfuse](https://github.com/langfuse/langfuse) | 38,540 | 2026-12-12 | ↑ | https://github.com/langfuse/langfuse | Open-source LLM observability — traces, evals, and cost telemetry for coding agents in prod. |
| [AgentScope](https://github.com/agentscope-ai/agentscope) | 37,499 | 2026-12-12 | ↑ | https://github.com/agentscope-ai/agentscope | Alibaba flexible multi-agent platform with message hub. |
| [Composio](https://github.com/ComposioHQ/composio) | 31,579 | 2026-12-12 | ↑ | https://github.com/ComposioHQ/composio | Tool integration layer — 250+ authenticated actions for agents. |
| [OpenAI Agents SDK](https://github.com/openai/openai-agents-python) | 31,194 | 2026-12-12 | ↑ | https://github.com/openai/openai-agents-python | Official agent loops, tools, and tracing for OpenAI models. |
| [GPT Researcher](https://github.com/assafelovic/gpt-researcher) | 31,162 | 2026-12-12 | ↑ | https://github.com/assafelovic/gpt-researcher | Deep-research agent for specs, RFCs, and library comparisons before you open the IDE. |
| [smolagents](https://github.com/huggingface/smolagents) | 30,800 | 2026-12-12 | ↑ | https://github.com/huggingface/smolagents | Minimal Hugging Face code agent library for tool use. |
| [Mastra](https://github.com/mastra-ai/mastra) | 30,167 | 2026-12-12 | ↑ | https://github.com/mastra-ai/mastra | TypeScript agents, workflows, evals, and observability. |
| [Semantic Kernel](https://github.com/microsoft/semantic-kernel) | 28,874 | 2026-12-12 | ↓ | https://github.com/microsoft/semantic-kernel | Microsoft orchestration SDK (.NET / Python / Java) with plugins. |
| [Vercel AI SDK](https://github.com/vercel/ai) | 28,537 | 2026-12-12 | ↑ | https://github.com/vercel/ai | Streaming chat UI + tool calling for Next.js and serverless agents. |
| [Haystack](https://github.com/deepset-ai/haystack) | 27,216 | 2026-12-12 | ↑ | https://github.com/deepset-ai/haystack | deepset framework for RAG + agentic pipelines in production. |
| [Inertia (Kotlin)](https://github.com/ag-ui-protocol/ag-ui) | 22,876 | 2026-12-12 | ↑ | https://github.com/ag-ui-protocol/ag-ui | AG-UI protocol + kits for agent-driven interfaces (emerging standard). |
| [Google ADK](https://github.com/google/adk-python) | 22,642 | 2026-12-12 | ↑ | https://github.com/google/adk-python | Google Agent Development Kit — build, evaluate, and deploy agents on Gemini with tool/MCP plugins. |
| [OpenAI Swarm](https://github.com/openai/swarm) | 22,297 | 2026-12-12 | ↑ | https://github.com/openai/swarm | Lightweight handoff-centric agent orchestration reference implementation. |
| [Pydantic AI](https://github.com/pydantic/pydantic-ai) | 21,674 | 2026-12-12 | ↑ | https://github.com/pydantic/pydantic-ai | Structured, validated agent runs with Pydantic models. |
| [CAMEL](https://github.com/camel-ai/camel) | 18,112 | 2026-12-12 | ↑ | https://github.com/camel-ai/camel | Communicative multi-agent framework — role-playing agents for research, codegen, and eval harnesses. |
| [Outlines](https://github.com/dottxt-ai/outlines) | 16,050 | 2026-12-12 | ↑ | https://github.com/dottxt-ai/outlines | Structured generation for tool JSON and schemas — reliable function calls in codegen pipelines. |
| [Instructor](https://github.com/instructor-ai/instructor) | 14,187 | 2026-12-12 | ↑ | https://github.com/instructor-ai/instructor | Structured LLM outputs (Pydantic) for reliable tool args and codegen pipelines. |
| [Portkey AI Gateway](https://github.com/Portkey-AI/gateway) | 13,512 | 2026-12-12 | ↑ | https://github.com/Portkey-AI/gateway | LLM routing, observability, and guardrails — production glue behind IDE agents and codegen pipelines. |
| [HumanLayer](https://github.com/humanlayer/humanlayer) | 13,037 | 2026-12-12 | ↑ | https://github.com/humanlayer/humanlayer | Human-in-the-loop approvals for tool calls — gate risky shell and deploy actions from IDE agents. |
| [Chainlit](https://github.com/Chainlit/chainlit) | 12,492 | 2026-12-12 | → | https://github.com/Chainlit/chainlit | Python UI kit for chatting with agents — rapid internal codegen assistant prototypes. |
| [Promptflow](https://github.com/microsoft/promptflow) | 11,291 | 2026-12-12 | → | https://github.com/microsoft/promptflow | Microsoft DAG flows for eval + deployment of LLM apps — pairs with Azure and VS Code agent tooling. |
| [BAML](https://github.com/BoundaryML/baml) | 9,673 | 2026-12-12 | ↑ | https://github.com/BoundaryML/baml | BoundaryML language for typed LLM functions — safer structured outputs in agent pipelines. |
| [Guardrails AI](https://github.com/guardrails-ai/guardrails) | 7,686 | 2026-12-12 | ↑ | https://github.com/guardrails-ai/guardrails | Validation and structured outputs for LLM apps — keep codegen agents inside schema-safe contracts. |
| [Julep](https://github.com/julep-ai/julep) | 6,578 | 2026-12-12 | → | https://github.com/julep-ai/julep | Stateful agent workflows with hosted memory — orchestrate multi-step codegen tasks with durable sessions. |
| [Helicone](https://github.com/Helicone/helicone) | 6,318 | 2026-12-12 | ↑ | https://github.com/Helicone/helicone | LLM gateway + observability — trace agent tool calls, cost, and latency in production. |
| [Marvin](https://github.com/PrefectHQ/marvin) | 6,220 | 2026-12-12 | → | https://github.com/PrefectHQ/marvin | Prefect's lightweight AI toolkit — typed tasks and agents that orchestrate repo and data workflows. |
| [Agency Swarm](https://github.com/VRSEN/agency-swarm) | 4,654 | 2026-12-12 | → | https://github.com/VRSEN/agency-swarm | OpenAI Assistants-style swarms — delegate repo research, tests, and patches across specialized agents. |
| [Pydantic Logfire](https://github.com/pydantic/logfire) | 4,590 | 2026-12-12 | ↑ | https://github.com/pydantic/logfire | Pydantic-native observability — structured traces for pydantic-ai agents and FastAPI codegen services. |

## Editors & IDE copilots
Where most builders live — inline completion plus agent panels.
| Name | Stars | Added | Trend | Link | Notes |
|------|------:|-------|:-----:|------|-------|
| [VS Code + extensions](https://code.visualstudio.com) | 195,554 | 2026-12-12 | ↑ | https://code.visualstudio.com | Default hub for Cline, Roo, Copilot, Continue, and MCP. |
| [Claude Code](https://docs.anthropic.com/en/docs/claude-code) | 159,146 | 2026-12-12 | ↑ | https://docs.anthropic.com/en/docs/claude-code | Anthropic terminal agent for repo-wide edits and CI debugging. |
| [Gemini CLI](https://github.com/google-gemini/gemini-cli) | 109,936 | 2026-12-12 | ↑ | https://github.com/google-gemini/gemini-cli | Google terminal agent for repo edits, search, and scripting from the shell. |
| [Zed](https://zed.dev) | 96,727 | 2026-12-12 | ↑ | https://zed.dev | Fast editor with inline AI + assistant panel. |
| [Void](https://github.com/voideditor/void) | 28,683 | 2026-12-12 | ↓ | https://github.com/voideditor/void | Open-source Cursor-class fork of VS Code for local AI control. |
| [Refact](https://github.com/smallcloudai/refact) | 3,530 | 2026-12-12 | → | https://github.com/smallcloudai/refact | Self-hosted open copilot + agent for VS Code and JetBrains with on-prem models. |
| [Supermaven](https://github.com/supermaven-inc/supermaven-nvim) | 1,453 | 2026-12-12 | new | https://github.com/supermaven-inc/supermaven-nvim | Ultra-fast inline completion — Neovim plugin (marketing site offline; org absorbed into Cursor). |
| [JetBrains AI Assistant](https://www.jetbrains.com/ai/) | — | 2026-12-12 | — | https://www.jetbrains.com/ai/ | Inline chat and completion across JetBrains IDEs. |

## MCP servers
Model Context Protocol — plug databases, GitHub, browsers, and SaaS into Cursor, Claude, VS Code, and more.
> Mega-lists: [punkpeye/awesome-mcp-servers](https://github.com/punkpeye/awesome-mcp-servers) · [Glama MCP directory](https://glama.ai/mcp/servers) · [Smithery](https://smithery.ai)
| Name | Stars | Added | Trend | Link | Notes |
|------|------:|-------|:-----:|------|-------|
| [MarkItDown](https://github.com/microsoft/markitdown) | 201,388 | 2026-12-12 | ↑ | https://github.com/microsoft/markitdown | Convert PDFs, Office, and HTML to Markdown for RAG and coding-agent context windows. |
| [MCP Filesystem](https://www.npmjs.com/package/@modelcontextprotocol/server-filesystem) | 92,822 | 2026-12-12 | ↑ | https://www.npmjs.com/package/@modelcontextprotocol/server-filesystem | Sandboxed file read/write for agents. |
| [MCP GitHub](https://www.npmjs.com/package/@modelcontextprotocol/server-github) | 92,822 | 2026-12-12 | ↑ | https://www.npmjs.com/package/@modelcontextprotocol/server-github | Issues, PRs, and repository APIs. |
| [MCP Postgres](https://www.npmjs.com/package/@modelcontextprotocol/server-postgres) | 92,822 | 2026-12-12 | ↑ | https://www.npmjs.com/package/@modelcontextprotocol/server-postgres | SQL against Postgres — pairs with coordination schemas. |
| [Context7](https://context7.com) | 66,343 | 2026-12-12 | ↑ | https://context7.com | Up-to-date library docs injected into agent context. |
| [Chrome DevTools MCP](https://github.com/ChromeDevTools/chrome-devtools-mcp) | 63,547 | 2026-12-12 | ↑ | https://github.com/ChromeDevTools/chrome-devtools-mcp | Debug live Chrome sessions from the IDE agent. |
| [Playwright MCP](https://github.com/microsoft/playwright-mcp) | 40,980 | 2026-12-12 | ↑ | https://github.com/microsoft/playwright-mcp | Browser automation for E2E verification from agents. |
| [GitHub MCP Server](https://github.com/github/github-mcp-server) | 35,251 | 2026-12-13 | new | https://github.com/github/github-mcp-server | Official GitHub MCP — issues, PRs, Actions, and repo context for IDE agents and Copilot. |
| [MCP Python SDK](https://github.com/modelcontextprotocol/python-sdk) | 25,143 | 2026-12-13 | new | https://github.com/modelcontextprotocol/python-sdk | Official Model Context Protocol Python SDK — build and wire MCP servers in agent stacks. |
| [Apify MCP](https://github.com/apify/apify-mcp-server) | 20,595 | 2026-12-12 | ↑ | https://github.com/apify/apify-mcp-server | Run Apify Actors (scraping and automation) from agents. |
| [Google MCP Toolbox for Databases](https://github.com/googleapis/mcp-toolbox) | 17,216 | 2026-12-13 | new | https://github.com/googleapis/mcp-toolbox | Open-source MCP server for AlloyDB, Cloud SQL, Spanner, and other Google Cloud databases. |
| [MCP TypeScript SDK](https://github.com/modelcontextprotocol/typescript-sdk) | 13,908 | 2026-12-13 | new | https://github.com/modelcontextprotocol/typescript-sdk | Official MCP TypeScript SDK — MCP clients and servers for Node and browser tooling. |
| [Keep MCP](https://github.com/keephq/keep) | 12,608 | 2026-12-13 | new | https://github.com/keephq/keep | Keep open-source alert management MCP — incidents, workflows, and on-call context for coding agents. |
| [MCP Inspector](https://github.com/modelcontextprotocol/inspector) | 11,480 | 2026-12-13 | new | https://github.com/modelcontextprotocol/inspector | Official MCP Inspector — debug tools, resources, and prompts when integrating MCP servers. |
| [AWS MCP](https://github.com/awslabs/mcp) | 10,021 | 2026-12-13 | new | https://github.com/awslabs/mcp | Official AWS MCP servers — documentation, CDK, Terraform patterns, and cloud ops from coding agents. |
| [Firecrawl MCP](https://github.com/firecrawl/firecrawl-mcp-server) | 8,060 | 2026-12-12 | ↑ | https://github.com/firecrawl/firecrawl-mcp-server | Search, scrape, and structured web research. |
| [Excalidraw MCP](https://github.com/excalidraw/excalidraw-mcp) | 5,752 | 2026-12-13 | new | https://github.com/excalidraw/excalidraw-mcp | Excalidraw MCP — create and edit whiteboard diagrams from coding and planning agents. |
| [Exa MCP](https://github.com/exa-labs/exa-mcp-server) | 5,330 | 2026-12-12 | ↑ | https://github.com/exa-labs/exa-mcp-server | Neural web search and page fetch for research agents. |
| [IBM MCP Context Forge](https://github.com/IBM/mcp-context-forge) | 4,993 | 2026-12-13 | new | https://github.com/IBM/mcp-context-forge | IBM Context Forge MCP — enterprise context gateways and governed tool routing for agents. |
| [Google MCP](https://github.com/google/mcp) | 4,772 | 2026-12-13 | new | https://github.com/google/mcp | Google MCP samples and servers — Gemini, Cloud, and Workspace tooling for agent integrations. |
| [Notion MCP](https://github.com/makenotion/notion-mcp-server) | 4,747 | 2026-12-12 | ↓ | https://github.com/makenotion/notion-mcp-server | Official Notion MCP — search pages, read blocks, and update docs from coding agents. |
| [Cloudflare MCP](https://github.com/cloudflare/mcp-server-cloudflare) | 4,534 | 2026-12-12 | ↑ | https://github.com/cloudflare/mcp-server-cloudflare | Workers, KV, R2, and DNS from MCP — deploy and debug edge code without leaving the agent session. |
| [Microsoft MCP catalog](https://github.com/microsoft/mcp) | 3,936 | 2026-12-13 | new | https://github.com/microsoft/mcp | Official Microsoft MCP server index — Graph, Fabric, and data-plane tools for Copilot and IDE clients. |
| [Grafana MCP](https://github.com/grafana/mcp-grafana) | 3,770 | 2026-12-13 | new | https://github.com/grafana/mcp-grafana | Official Grafana MCP — dashboards, Prometheus/Loki queries, alerting, and OnCall from IDE agents. |
| [Browserbase MCP Server](https://github.com/browserbase/mcp-server-browserbase) | 3,397 | 2026-12-13 | new | https://github.com/browserbase/mcp-server-browserbase | Browserbase MCP — cloud headless browsers, sessions, and automation for agent scraping loops. |
| [Supabase MCP](https://github.com/supabase/mcp) | 3,055 | 2026-12-12 | → | https://github.com/supabase/mcp | Official Supabase MCP — Postgres, auth, and storage tools for Cursor and Claude without custom SQL glue. |
| [Figma MCP Server Guide](https://github.com/figma/mcp-server-guide) | 2,629 | 2026-12-13 | new | https://github.com/figma/mcp-server-guide | Figma Dev Mode MCP reference — design context, variables, and Code Connect workflows for agents. |
| [Tavily MCP](https://github.com/tavily-ai/tavily-mcp) | 2,518 | 2026-12-13 | new | https://github.com/tavily-ai/tavily-mcp | Official Tavily MCP — real-time web search and extract tuned for LLM agents and research flows. |
| [Kubernetes MCP](https://github.com/containers/kubernetes-mcp-server) | 2,320 | 2026-12-13 | new | https://github.com/containers/kubernetes-mcp-server | Native Go MCP for Kubernetes and OpenShift — CRUD resources, pod logs, Helm, and Tekton without wrapping kubectl. |
| [MySQL MCP Server](https://github.com/benborla/mcp-server-mysql) | 2,240 | 2026-12-13 | new | https://github.com/benborla/mcp-server-mysql | MySQL MCP — schema introspection, queries, and safe read/write SQL from IDE coding agents. |
| [Stripe Agent Toolkit](https://github.com/stripe/ai) | 2,133 | 2026-12-12 | → | https://github.com/stripe/ai | Stripe payments and billing tools for agent frameworks — customers, invoices, and checkout from MCP clients. |
| [MATLAB MCP Server](https://github.com/matlab/matlab-mcp-server) | 1,957 | 2026-12-13 | new | https://github.com/matlab/matlab-mcp-server | Official MathWorks MATLAB MCP — run MATLAB code, toolboxes, and plots from agent tool loops. |
| [Slack MCP Server](https://github.com/korotovsky/slack-mcp-server) | 1,927 | 2026-12-13 | new | https://github.com/korotovsky/slack-mcp-server | Slack MCP — channels, messages, and workspace search for coding agents coordinating in Slack. |
| [Docker MCP](https://github.com/docker/mcp-gateway) | 1,671 | 2026-12-12 | ↑ | https://github.com/docker/mcp-gateway | Docker MCP Gateway — run containerized MCP servers and discover tools from Cursor and Claude. |
| [Brave Search MCP](https://github.com/brave/brave-search-mcp-server) | 1,633 | 2026-12-13 | new | https://github.com/brave/brave-search-mcp-server | Brave Search MCP — privacy-focused web search and news for agent research loops. |
| [Qdrant MCP Server](https://github.com/qdrant/mcp-server-qdrant) | 1,587 | 2026-12-13 | new | https://github.com/qdrant/mcp-server-qdrant | Official Qdrant MCP — vector collections, upsert, and similarity search for RAG agent loops. |
| [Terraform MCP](https://github.com/hashicorp/terraform-mcp-server) | 1,565 | 2026-12-13 | new | https://github.com/hashicorp/terraform-mcp-server | HashiCorp Terraform MCP — Registry providers/modules, HCP Terraform workspaces, and IaC automation. |
| [ElevenLabs MCP](https://github.com/elevenlabs/elevenlabs-mcp) | 1,561 | 2026-12-13 | new | https://github.com/elevenlabs/elevenlabs-mcp | Official ElevenLabs MCP — voices, text-to-speech, and dubbing tools for multimodal coding agents. |
| [Tavily](https://github.com/tavily-ai/tavily-python) | 1,439 | 2026-12-12 | → | https://github.com/tavily-ai/tavily-python | Research API for agents — web search snippets tuned for coding copilots and deep-research loops. |
| [Azure MCP](https://github.com/Azure/azure-mcp) | 1,224 | 2026-12-13 | new | https://github.com/Azure/azure-mcp | Microsoft Azure MCP — subscription resources, diagnostics, and deployment context for IDE agents. |
| [Atlassian MCP (Jira)](https://github.com/atlassian/atlassian-mcp-server) | 1,215 | 2026-12-13 | new | https://github.com/atlassian/atlassian-mcp-server | Official remote MCP for Jira, Confluence, and Bitbucket — search and update work via OAuth from Cursor/Claude. |
| [MongoDB MCP](https://github.com/mongodb-js/mongodb-mcp-server) | 1,171 | 2026-12-13 | new | https://github.com/mongodb-js/mongodb-mcp-server | Official MongoDB MCP — query Atlas or self-hosted clusters and run aggregations from coding agents. |
| [Arcade MCP](https://github.com/ArcadeAI/arcade-mcp) | 1,118 | 2026-12-12 | → | https://github.com/ArcadeAI/arcade-mcp | OAuth-backed tool platform — Gmail, GitHub, and SaaS actions for MCP and agent frameworks. |
| [Neo4j MCP](https://github.com/neo4j-contrib/mcp-neo4j) | 997 | 2026-12-12 | → | https://github.com/neo4j-contrib/mcp-neo4j | Graph queries from MCP clients — map services, deps, and code relationships for architecture agents. |
| [Sentry MCP](https://github.com/getsentry/sentry-mcp) | 991 | 2026-12-12 | → | https://github.com/getsentry/sentry-mcp | Issues, traces, and releases in MCP — let agents triage prod errors while patching code. |
| [JetBrains MCP](https://github.com/jetbrains/mcp-jetbrains) | 962 | 2026-12-13 | new | https://github.com/jetbrains/mcp-jetbrains | Official JetBrains MCP — IDE project context and tooling hooks for JetBrains-based coding agents. |
| [ClickHouse MCP](https://github.com/clickhouse/mcp-clickhouse) | 929 | 2026-12-13 | new | https://github.com/clickhouse/mcp-clickhouse | Official ClickHouse MCP — run queries and inspect databases from agent sessions. |
| [Vercel Next.js DevTools MCP](https://github.com/vercel/next-devtools-mcp) | 836 | 2026-12-13 | new | https://github.com/vercel/next-devtools-mcp | Official Vercel Next.js DevTools MCP — App Router diagnostics and dev server context for coding agents. |
| [Elasticsearch MCP](https://github.com/elastic/mcp-server-elasticsearch) | 744 | 2026-12-13 | new | https://github.com/elastic/mcp-server-elasticsearch | Official Elastic MCP — search indices, run ES|QL, and debug observability stacks from agents. |
| [Vercel MCP Handler](https://github.com/vercel-labs/mcp-handler) | 716 | 2026-12-13 | new | https://github.com/vercel-labs/mcp-handler | Vercel MCP Handler — helpers and patterns for building and hosting MCP servers on Vercel edge and Node. |
| [Semgrep MCP](https://github.com/semgrep/mcp) | 686 | 2026-12-13 | new | https://github.com/semgrep/mcp | Semgrep MCP — static analysis rules, supply-chain scans, and findings triage for secure coding agents. |
| [Neon MCP](https://github.com/neondatabase/mcp-server-neon) | 672 | 2026-12-12 | → | https://github.com/neondatabase/mcp-server-neon | Serverless Postgres branches from MCP — spin dev databases for agent migrations and schema tests. |
| [Mem0 MCP](https://github.com/mem0ai/mem0-mcp) | 662 | 2026-12-13 | new | https://github.com/mem0ai/mem0-mcp | Official Mem0 MCP — long-term agent memory CRUD and search for multi-session coding assistants. |
| [Redis MCP](https://github.com/redis/mcp-redis) | 647 | 2026-12-12 | ↑ | https://github.com/redis/mcp-redis | Official Redis MCP — search keys, run commands, and debug agent session caches from the IDE. |
| [Cloud Run MCP](https://github.com/GoogleCloudPlatform/cloud-run-mcp) | 643 | 2026-12-13 | new | https://github.com/GoogleCloudPlatform/cloud-run-mcp | Google Cloud Run MCP — deploy services, inspect revisions, and stream logs for GCP agent workflows. |
| [dbt MCP](https://github.com/dbt-labs/dbt-mcp) | 628 | 2026-12-13 | new | https://github.com/dbt-labs/dbt-mcp | Official dbt Labs MCP — projects, models, and lineage context for analytics engineering agents. |
| [Chroma MCP](https://github.com/chroma-core/chroma-mcp) | 605 | 2026-12-13 | new | https://github.com/chroma-core/chroma-mcp | Official Chroma MCP — embed, index, and query local or hosted vector stores from IDE agents. |
| [Docker MCP Registry](https://github.com/docker/mcp-registry) | 600 | 2026-12-13 | new | https://github.com/docker/mcp-registry | Docker MCP Registry — discover, pull, and wire containerized MCP servers for local agent stacks. |
| [MotherDuck MCP](https://github.com/motherduckdb/mcp-server-motherduck) | 547 | 2026-12-12 | → | https://github.com/motherduckdb/mcp-server-motherduck | DuckDB analytics via MCP — query logs and metrics warehouses from IDE agents without SQL clients. |
| [Salesforce CLI MCP](https://github.com/salesforcecli/mcp) | 492 | 2026-12-13 | new | https://github.com/salesforcecli/mcp | Salesforce CLI MCP — org metadata, SOQL, and deployment context for coding agents on Salesforce stacks. |
| [Zapier MCP](https://github.com/zapier/mcp) | 470 | 2026-12-13 | new | https://github.com/zapier/mcp | Official Zapier MCP plugin distribution — wire hosted Zaps and app actions into MCP-capable clients. |
| [monday.com MCP](https://github.com/mondaycom/mcp) | 440 | 2026-12-13 | new | https://github.com/mondaycom/mcp | Official monday.com MCP — boards, items, and structured work data for reliable agent automation. |
| [E2B MCP Server](https://github.com/e2b-dev/mcp-server) | 397 | 2026-12-13 | new | https://github.com/e2b-dev/mcp-server | E2B cloud sandbox MCP — spin up isolated runtimes, exec, and file IO for agent tool loops. |
| [Mapbox MCP Server](https://github.com/mapbox/mcp-server) | 378 | 2026-12-13 | new | https://github.com/mapbox/mcp-server | Mapbox MCP — geocoding, directions, and map tiles for location-aware coding agents. |
| [Linear MCP](https://github.com/jerhadf/linear-mcp-server) | 348 | 2026-12-12 | → | https://github.com/jerhadf/linear-mcp-server | Issues, projects, and cycles from Linear — sync sprint work with IDE agents without tab switching. |
| [Postman MCP Server](https://github.com/postmanlabs/postman-mcp-server) | 338 | 2026-12-13 | new | https://github.com/postmanlabs/postman-mcp-server | Official Postman MCP — collections, OpenAPI specs, and environments for API testing from IDE agents. |
| [Hugging Face MCP](https://github.com/huggingface/hf-mcp-server) | 330 | 2026-12-13 | new | https://github.com/huggingface/hf-mcp-server | Official Hugging Face MCP — models, datasets, Spaces, and Hub context for ML coding agents. |
| [SQLite MCP](https://github.com/modelcontextprotocol/servers-archived/tree/main/src/sqlite) | 304 | 2026-12-12 | → | https://github.com/modelcontextprotocol/servers-archived/tree/main/src/sqlite | Read-only SQLite queries from MCP — inspect local app databases and fixtures during agent debugging. |
| [Snowflake MCP](https://github.com/Snowflake-Labs/mcp) | 302 | 2026-12-13 | new | https://github.com/Snowflake-Labs/mcp | Snowflake Labs MCP — query warehouses, run SQL, and inspect schemas from agent sessions. |
| [Strands Agents MCP](https://github.com/strands-agents/mcp-server) | 297 | 2026-12-13 | new | https://github.com/strands-agents/mcp-server | Strands Agents MCP — AWS Strands Agents docs and APIs for vibe-coding multi-step agents from the IDE. |
| [CrowdStrike Falcon MCP](https://github.com/CrowdStrike/falcon-mcp) | 292 | 2026-12-13 | new | https://github.com/CrowdStrike/falcon-mcp | CrowdStrike Falcon MCP — detections, incidents, and endpoint context for security automation agents. |
| [Milvus MCP Server](https://github.com/zilliztech/mcp-server-milvus) | 245 | 2026-12-13 | new | https://github.com/zilliztech/mcp-server-milvus | Official Milvus MCP — collections, insert, and vector search for large-scale RAG agent backends. |
| [Render MCP Server](https://github.com/render-oss/render-mcp-server) | 207 | 2026-12-13 | new | https://github.com/render-oss/render-mcp-server | Official Render MCP — services, deploys, and logs for agents shipping to Render infrastructure. |
| [Railway MCP](https://github.com/railwayapp/railway-mcp-server) | 192 | 2026-12-13 | new | https://github.com/railwayapp/railway-mcp-server | Official Railway MCP — deploy and manage services, env vars, and logs from coding agents. |
| [Langfuse MCP Server](https://github.com/langfuse/mcp-server-langfuse) | 176 | 2026-12-13 | new | https://github.com/langfuse/mcp-server-langfuse | Langfuse MCP — traces, prompts, and eval datasets for LLM observability from IDE agents. |
| [Confluent MCP](https://github.com/confluentinc/mcp-confluent) | 172 | 2026-12-13 | new | https://github.com/confluentinc/mcp-confluent | Confluent MCP — Kafka topics, schemas, and Flink SQL context for streaming data agents. |
| [Weaviate MCP Server](https://github.com/weaviate/mcp-server-weaviate) | 162 | 2026-12-13 | new | https://github.com/weaviate/mcp-server-weaviate | Weaviate MCP — schema, hybrid search, and generative RAG queries from IDE coding agents. |
| [Microsoft Clarity MCP](https://github.com/microsoft/clarity-mcp-server) | 156 | 2026-12-13 | new | https://github.com/microsoft/clarity-mcp-server | Microsoft Clarity MCP — session replays and heatmaps context for frontend-focused coding agents. |
| [BrowserStack MCP Server](https://github.com/browserstack/mcp-server) | 155 | 2026-12-13 | new | https://github.com/browserstack/mcp-server | BrowserStack MCP — automate real-device and desktop browsers for agent-driven QA from the IDE. |
| [PostHog MCP](https://github.com/posthog/mcp) | 152 | 2026-12-13 | new | https://github.com/posthog/mcp | PostHog MCP — product analytics, feature flags, and session replay context for agent-driven shipping loops. |
| [Socket MCP](https://github.com/SocketDev/socket-mcp) | 145 | 2026-12-13 | new | https://github.com/SocketDev/socket-mcp | Socket MCP — dependency supply-chain risk, alerts, and SBOM context for agent security reviews. |
| [Auth0 MCP Server](https://github.com/auth0/auth0-mcp-server) | 126 | 2026-12-13 | new | https://github.com/auth0/auth0-mcp-server | Official Auth0 MCP — tenants, applications, and user management for agent-driven auth workflows. |
| [Harness MCP Server](https://github.com/harness/mcp-server) | 120 | 2026-12-13 | new | https://github.com/harness/mcp-server | Official Harness MCP — pipelines, deployments, and feature flags for CI/CD-aware agent workflows. |
| [Twilio MCP](https://github.com/twilio-labs/mcp) | 114 | 2026-12-13 | new | https://github.com/twilio-labs/mcp | Twilio Labs MCP — SMS, voice, and Verify APIs wired into agent clients for comms automation. |
| [Square MCP Server](https://github.com/square/square-mcp-server) | 113 | 2026-12-13 | new | https://github.com/square/square-mcp-server | Square MCP — catalog, payments, and merchant APIs for commerce-aware coding assistants. |
| [CircleCI MCP Server](https://github.com/CircleCI-Public/mcp-server-circleci) | 95 | 2026-12-13 | new | https://github.com/CircleCI-Public/mcp-server-circleci | Official CircleCI MCP — pipelines, workflows, and job logs for CI-aware coding agents. |
| [LlamaCloud MCP](https://github.com/run-llama/mcp-server-llamacloud) | 87 | 2026-12-13 | new | https://github.com/run-llama/mcp-server-llamacloud | LlamaCloud MCP — managed parse, index, and retrieve pipelines for document RAG in coding agents. |
| [Okta MCP Server](https://github.com/okta/okta-mcp-server) | 85 | 2026-12-13 | new | https://github.com/okta/okta-mcp-server | Official Okta MCP — users, groups, and app assignments for identity-aware agent workflows. |
| [Heroku MCP Server](https://github.com/heroku/heroku-mcp-server) | 83 | 2026-12-13 | new | https://github.com/heroku/heroku-mcp-server | Official Heroku Platform MCP — apps, dynos, and add-ons via the Heroku CLI from coding agents. |
| [DigitalOcean MCP](https://github.com/digitalocean/digitalocean-mcp) | 80 | 2026-12-13 | new | https://github.com/digitalocean/digitalocean-mcp | Official DigitalOcean MCP — deploy and manage App Platform apps and resources from IDE agents. |
| [Tinybird MCP](https://github.com/tinybirdco/mcp-tinybird) | 79 | 2026-12-13 | new | https://github.com/tinybirdco/mcp-tinybird | Tinybird MCP — real-time analytics pipes and SQL endpoints for data-heavy agent workflows. |
| [Netlify MCP](https://github.com/netlify/netlify-mcp) | 76 | 2026-12-13 | new | https://github.com/netlify/netlify-mcp | Official Netlify MCP — deploy sites, manage env vars, and inspect builds from coding agents. |
| [Pinecone MCP](https://github.com/pinecone-io/pinecone-mcp) | 72 | 2026-12-13 | new | https://github.com/pinecone-io/pinecone-mcp | Official Pinecone MCP — vector index upsert, query, and namespace management for RAG coding agents. |
| [Sanity MCP Server](https://github.com/sanity-io/sanity-mcp-server) | 70 | 2026-12-13 | new | https://github.com/sanity-io/sanity-mcp-server | Official Sanity MCP — GROQ queries, schema, and content mutations for headless CMS agent workflows. |
| [Supadata MCP](https://github.com/supadata-ai/mcp) | 67 | 2026-12-13 | new | https://github.com/supadata-ai/mcp | Supadata MCP — YouTube, web, and transcript extract APIs for research-heavy coding agents. |
| [Upstash MCP](https://github.com/upstash/mcp-server) | 61 | 2026-12-13 | new | https://github.com/upstash/mcp-server | Official Upstash MCP — Redis, QStash, and serverless data APIs for agent backends. |
| [Axiom MCP](https://github.com/axiomhq/mcp-server-axiom) | 60 | 2026-12-13 | new | https://github.com/axiomhq/mcp-server-axiom | Axiom MCP — log search, datasets, and observability queries for debugging agent runs from the IDE. |
| [Buildkite MCP](https://github.com/buildkite/buildkite-mcp-server) | 57 | 2026-12-13 | new | https://github.com/buildkite/buildkite-mcp-server | Official Buildkite MCP — pipelines, builds, and CI status for agent-driven delivery workflows. |
| [Datadog MCP](https://github.com/datadog-labs/mcp-server) | 50 | 2026-12-13 | new | https://github.com/datadog-labs/mcp-server | Official Datadog MCP setup — connect agents to logs, metrics, traces, and incidents (hosted `mcp.datadoghq.com`). |
| [Prisma MCP](https://github.com/prisma/mcp) | 49 | 2026-12-13 | new | https://github.com/prisma/mcp | Prisma MCP — schema, migrations, and database introspection for TypeScript data layers in agents. |
| [Pinecone Assistant MCP](https://github.com/pinecone-io/assistant-mcp) | 45 | 2026-12-13 | new | https://github.com/pinecone-io/assistant-mcp | Pinecone Assistant MCP — managed RAG assistants, file ingest, and chat over Pinecone hosted indexes. |
| [GitGuardian MCP](https://github.com/GitGuardian/ggmcp) | 44 | 2026-12-13 | new | https://github.com/GitGuardian/ggmcp | GitGuardian secrets-detection MCP — scan repos and diffs for leaked credentials from IDE agents. |
| [Honeycomb MCP](https://github.com/honeycombio/honeycomb-mcp) | 42 | 2026-12-13 | new | https://github.com/honeycombio/honeycomb-mcp | Honeycomb MCP — query traces, datasets, and SLO burn from IDE agents debugging production agent runs. |
| [Shopify Dev MCP (Gemini)](https://github.com/Shopify/dev-mcp-gemini-cli) | 30 | 2026-12-13 | new | https://github.com/Shopify/dev-mcp-gemini-cli | Shopify Dev MCP setup for Gemini CLI — Admin API, theme, and app extension tooling for agents. |
| [LaunchDarkly MCP](https://github.com/launchdarkly/mcp-server) | 27 | 2026-12-13 | new | https://github.com/launchdarkly/mcp-server | Official LaunchDarkly MCP — feature flags and environments from IDE agents without dashboard tab switching. |
| [Browserless MCP](https://github.com/browserless/browserless-mcp) | 19 | 2026-12-13 | new | https://github.com/browserless/browserless-mcp | Browserless MCP — headless Chrome automation, PDF/screenshot, and scrape tools for coding agents. |
| [Wix MCP](https://github.com/wix/wix-mcp) | 16 | 2026-12-13 | new | https://github.com/wix/wix-mcp | Wix MCP — site, CMS, and headless APIs for agents building on the Wix platform. |
| [Temporal MCP](https://github.com/temporalio/temporal-mcp) | 13 | 2026-12-13 | new | https://github.com/temporalio/temporal-mcp | Official Temporal MCP — workflows, schedules, and namespace ops from coding agents. |
| [New Relic MCP](https://github.com/newrelic/mcp-server) | 7 | 2026-12-13 | new | https://github.com/newrelic/mcp-server | Official New Relic MCP — query NRQL, entities, and alerts for observability-aware coding agents. |
| [HubSpot MCP](https://github.com/HubSpot/mcp-server) | 6 | 2026-12-13 | new | https://github.com/HubSpot/mcp-server | Official HubSpot MCP — CRM objects, pipelines, and marketing data for agent-driven sales workflows. |
| [PlanetScale MCP](https://github.com/planetscale/mcp-server) | 6 | 2026-12-13 | new | https://github.com/planetscale/mcp-server | Official PlanetScale MCP — branches, schemas, and Vitess-backed MySQL ops from coding agents. |
| [Deepgram MCP](https://github.com/deepgram/mcp) | 3 | 2026-12-13 | new | https://github.com/deepgram/mcp | Deepgram MCP — speech-to-text, text-to-speech, and audio intelligence tools for multimodal coding agents. |
| [Fly Internal DNS MCP](https://github.com/fly-apps/mcp-internal-dns) | 2 | 2026-12-13 | new | https://github.com/fly-apps/mcp-internal-dns | Fly.io internal DNS MCP — query 6PN records and service discovery from coding agents. |
| [Fly Sprites MCP](https://github.com/superfly/sprites-mcp) | 2 | 2026-12-13 | new | https://github.com/superfly/sprites-mcp | Official Fly.io Sprites MCP — remote agent sandboxes with exec, files, and checkpoints on Fly. |

## Memory & context
| Name | Stars | Added | Trend | Link | Notes |
|------|------:|-------|:-----:|------|-------|
| [Crawl4AI](https://github.com/unclecode/crawl4ai) | 88,936 | 2026-12-12 | ↑ | https://github.com/unclecode/crawl4ai | LLM-friendly web crawler — turn docs sites and changelogs into markdown chunks for RAG pipelines. |
| [Mem0](https://github.com/mem0ai/mem0) | 70,429 | 2026-12-12 | ↑ | https://github.com/mem0ai/mem0 | Memory layer — facts and preferences across sessions. |
| [Qdrant](https://github.com/qdrant/qdrant) | 36,018 | 2026-12-12 | ↑ | https://github.com/qdrant/qdrant | Vector search engine with filtering — fast RAG backends for repo docs and agent memory tiers. |
| [Cognee](https://github.com/topoteretes/cognee) | 33,979 | 2026-12-12 | ↑ | https://github.com/topoteretes/cognee | Knowledge-graph memory layer — ingest code and chats so agents recall architecture decisions. |
| [Graphiti](https://github.com/getzep/graphiti) | 33,517 | 2026-12-12 | ↑ | https://github.com/getzep/graphiti | Temporal knowledge graph for agents — evolving facts from chats and repo events. |
| [Chroma](https://github.com/chroma-core/chroma) | 29,872 | 2026-12-12 | ↑ | https://github.com/chroma-core/chroma | Embedding database for RAG — chunk code/docs into agent-retrievable context stores. |
| [Repomix](https://github.com/yamadashy/repomix) | 29,871 | 2026-12-12 | ↑ | https://github.com/yamadashy/repomix | Pack whole repos into one LLM-friendly file — onboard coding agents without manual tree dumps. |
| [AGENTS.md](https://agents.md/) | 25,992 | 2026-12-12 | ↑ | https://agents.md/ | Convention for repo-local agent instructions. |
| [Letta](https://github.com/letta-ai/letta) | 25,731 | 2026-12-12 | ↑ | https://github.com/letta-ai/letta | Stateful agents with durable memory (MemGPT lineage) for long-horizon coding and research sessions. |
| [Vanna](https://github.com/vanna-ai/vanna) | 23,780 | 2026-12-12 | → | https://github.com/vanna-ai/vanna | Natural-language to SQL — train on your schema so coding agents query warehouses without hand-written queries. |
| [Weaviate](https://github.com/weaviate/weaviate) | 16,993 | 2026-12-12 | ↓ | https://github.com/weaviate/weaviate | Vector database with hybrid search — long-term memory backend for multi-agent code assistants. |
| [Gitingest](https://github.com/coderamp-labs/gitingest) | 16,328 | 2026-12-12 | ↑ | https://github.com/coderamp-labs/gitingest | Turn any GitHub tree into a digest for prompts — fast context for PR review and refactor agents. |
| [Unstructured](https://github.com/Unstructured-IO/unstructured) | 15,857 | 2026-12-12 | ↑ | https://github.com/Unstructured-IO/unstructured | Document parsing pipelines for RAG — PDFs and tickets into chunks coding agents can search. |
| [LanceDB](https://github.com/lancedb/lancedb) | 12,080 | 2026-12-12 | ↑ | https://github.com/lancedb/lancedb | Embedded multimodal vector DB — local code/doc retrieval without a separate server. |
| [FalkorDB](https://github.com/FalkorDB/FalkorDB) | 10,592 | 2026-12-12 | ↑ | https://github.com/FalkorDB/FalkorDB | Graph database tuned for GraphRAG — relationship-aware retrieval for multi-hop code and architecture questions. |
| [Honcho](https://github.com/plastic-labs/honcho) | 8,482 | 2026-12-12 | ↑ | https://github.com/plastic-labs/honcho | User modeling and session memory — persistent preferences across long IDE agent threads. |
| [Zep](https://github.com/getzep/zep) | 5,046 | 2026-12-12 | → | https://github.com/getzep/zep | Long-term memory service for chat agents — session facts and graph retrieval for IDEs. |
| [Ghost](https://ghost.build) | — | 2026-12-12 | — | https://ghost.build | Forkable Postgres + MCP workspace for durable agent state. |

## Rules & prompts
| Name | Stars | Added | Trend | Link | Notes |
|------|------:|-------|:-----:|------|-------|
| [system-prompts-and-models-of-ai-tools](https://github.com/x1xhlol/system-prompts-and-models-of-ai-tools) | 145,150 | 2026-12-12 | ↑ | https://github.com/x1xhlol/system-prompts-and-models-of-ai-tools | Reference prompts for major tools (educational). |
| [awesome-cursorrules](https://github.com/PatrickJS/awesome-cursorrules) | 41,238 | 2026-12-12 | ↑ | https://github.com/PatrickJS/awesome-cursorrules | Community Cursor rule templates. |
| [Cursor Directory](https://cursor.directory/) | — | 2026-12-12 | — | https://cursor.directory/ | Searchable rules and MCP configs. |

## Testing & review
| Name | Stars | Added | Trend | Link | Notes |
|------|------:|-------|:-----:|------|-------|
| [Promptfoo](https://github.com/promptfoo/promptfoo) | 28,322 | 2026-12-12 | ↑ | https://github.com/promptfoo/promptfoo | CLI + UI for LLM evals and red-teaming — regression-test prompts before agent releases ship. |
| [Stagehand](https://github.com/browserbase/stagehand) | 26,311 | 2026-12-12 | ↑ | https://github.com/browserbase/stagehand | Playwright-style browser automation library designed for AI agents doing UI verification. |
| [Skyvern](https://github.com/Skyvern-AI/skyvern) | 23,665 | 2026-12-12 | ↑ | https://github.com/Skyvern-AI/skyvern | LLM-driven browser automation — agents complete multi-step web workflows for QA and ops scripting. |
| [Opik](https://github.com/comet-ml/opik) | 23,612 | 2026-12-12 | ↑ | https://github.com/comet-ml/opik | Comet's open LLM evaluation platform — datasets, experiments, and production monitoring for agents. |
| [Semgrep](https://semgrep.dev) | 18,324 | 2026-12-12 | ↑ | https://semgrep.dev | Static analysis — pair with agent-generated patches. |
| [PR-Agent](https://github.com/qodo-ai/pr-agent) | 17,044 | 2026-12-12 | ↑ | https://github.com/qodo-ai/pr-agent | Open-source PR reviewer — descriptions, suggestions, and tests from diff context (Qodo ecosystem). |
| [Ragas](https://github.com/vibrantlabsai/ragas) | 16,599 | 2026-12-12 | ↑ | https://github.com/vibrantlabsai/ragas | RAG and agent eval metrics — faithfulness and context precision scores before shipping codegen assistants. |
| [Arize Phoenix](https://github.com/Arize-ai/phoenix) | 12,641 | 2026-12-12 | ↑ | https://github.com/Arize-ai/phoenix | Open-source tracing and evals for LLM apps — debug agent tool loops and retrieval quality. |
| [Steel Browser](https://github.com/steel-dev/steel-browser) | 8,103 | 2026-12-12 | ↑ | https://github.com/steel-dev/steel-browser | Headless browser stack for AI agents — reliable DOM automation beyond ad-hoc Playwright scripts. |
| [AgentOps](https://github.com/AgentOps-AI/agentops) | 6,002 | 2026-12-12 | → | https://github.com/AgentOps-AI/agentops | Session replay for LLM agents — cost, latency, and tool-call timelines for debugging IDE bots. |
| [Braintrust](https://github.com/braintrustdata/braintrust-sdk) | 33 | 2026-12-12 | → | https://github.com/braintrustdata/braintrust-sdk | Evals and logging SDK — score agent traces, compare prompts, and gate releases before prod deploys. |
| [CodeRabbit](https://coderabbit.ai) | — | 2026-12-12 | — | https://coderabbit.ai | Automated PR reviews with line comments. |
| [Greptile](https://www.greptile.com) | — | 2026-12-12 | — | https://www.greptile.com | Whole-repo review bot with learning across PRs. |
| [Qodo (Codium)](https://www.qodo.ai/) | — | 2026-12-12 | — | https://www.qodo.ai/ | AI test generation and PR review in the IDE. |

## Self-host & coordination
| Name | Stars | Added | Trend | Link | Notes |
|------|------:|-------|:-----:|------|-------|
| [Ollama](https://github.com/ollama/ollama) | 190,073 | 2026-12-12 | ↑ | https://github.com/ollama/ollama | Run open-weight models locally — backbone for Continue, Open WebUI, and private agents. |
| [Daytona](https://github.com/daytonaio/daytona) | 71,139 | 2026-12-12 | ↓ | https://github.com/daytonaio/daytona | Reproducible dev environments API — spin sandboxes for coding agents and CI without local setup. |
| [E2B](https://github.com/e2b-dev/e2b) | 15,222 | 2026-12-12 | ↑ | https://github.com/e2b-dev/e2b | Sandbox APIs for code-interpreter and agent environments in the cloud. |
| [Browserbase](https://github.com/browserbase/sdk-python) | 97 | 2026-12-12 | → | https://github.com/browserbase/sdk-python | Managed headless browsers for agents — session APIs that pair with Stagehand and coding copilots. |
| [Agent Blackboard (pattern)](https://github.com/GitDakky/agent-blackboard) | 1 | 2026-12-12 | → | https://github.com/GitDakky/agent-blackboard | Postgres workspace_* SQL protocol for multi-agent tasks + provenance (Docker + MCP). |

## Contribute

1. Edit **`data/entries.yaml`** (one entry per tool; include `added: YYYY-MM-DD` for new rows).
2. Run `scripts/refresh-metrics.sh` and `scripts/generate-readme.py` (or let the daily GitHub Action do it).
3. PR must pass the link check (`.github/workflows/links.yml`).

See [CONTRIBUTING.md](CONTRIBUTING.md) · launch notes [docs/SHARE.md](docs/SHARE.md) · rename checklist [RENAME_AND_SHIP.md](RENAME_AND_SHIP.md).

## License

[![CC0](https://img.shields.io/badge/license-CC0-lightgrey.svg)](LICENSE) — public domain list. Trademarks belong to their owners.

<p align="center"><sub>⭐️ Star = bookmark for the next time you set up a new machine.</sub></p>
