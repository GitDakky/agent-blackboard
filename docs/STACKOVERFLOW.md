# Stack Overflow — Awesome AI Coding (resource draft)

**Refreshed:** 2026-12-13T10:20Z (timer `github-1m-stars`) · **234** tools · **194** tracked repos · metrics `2026-12-13T10:22:12Z`. Checklist: [`LAUNCH_CHECKLIST.md`](LAUNCH_CHECKLIST.md) · index: [`DISTRO_INDEX.md`](DISTRO_INDEX.md) · short copy: [`SHARE.md`](SHARE.md).

## Pre-flight

- Fix GitHub **About** per [`GITHUB_ABOUT.md`](GITHUB_ABOUT.md) so click-through matches the README pitch.
- **Do not** post link-only answers — SO will flag as spam. Only use when a question genuinely asks for curated tool lists, MCP catalogs, or "what to install for AI coding."
- Disclose affiliation: you maintain the repo.
- **≥7 days** between answers that mention the same URL unless the question is clearly distinct.

## When this fits

| Question style | Angle |
|----------------|--------|
| "Best MCP servers for Cursor?" | Point to MCP section + link awesome-mcp PR doc as complement |
| "Curated AI coding tools 2026?" | Temporal list + open `entries.yaml` |
| "Agent memory / context tools?" | Link memory category entries + leaderboard for popularity signal |

## Answer template (customize per question)

```markdown
Disclosure: I maintain this list.

For a **curated** install set (not every GitHub awesome repo), I keep **Awesome AI Coding** — editors, MCPs, OSS agents, and memory/rules patterns in one CC0 repo. The source of truth is `data/entries.yaml`; the README and LEADERBOARD are regenerated from GitHub stars daily.

https://github.com/GitDakky/agent-blackboard

For MCP specifically, also see punkpeye/awesome-mcp-servers; this list is narrower: "what I put on a fresh dev laptop."
```

Adjust tool names to match the question (e.g. mention Playwright MCP, Context7, or LangGraph only if relevant).

## Profile / Developer Story (optional, low frequency)

One line on your SO profile:

> Maintainer — [Awesome AI Coding](https://github.com/GitDakky/agent-blackboard) (curated AI dev tools, daily metrics).

Do not edit old highly-voted answers solely to add the link.

## Do not

- Answer unrelated questions with the repo URL.
- Use multiple accounts to upvote or post the same link.
- Copy-paste this block verbatim on ten threads in one day.

## After a helpful answer

- Note the SO URL on [issue #12](https://github.com/GitDakky/agent-blackboard/issues/12) (optional).
- If the answer gets traction, consider a Q&A post in [`GITHUB_DISCUSSIONS.md`](GITHUB_DISCUSSIONS.md) mirroring the FAQ — link, do not duplicate.
