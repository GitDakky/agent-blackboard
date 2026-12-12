# MCP setup

Agents should call `workspace_*` SQL functions through an MCP server that can run SQL against your blackboard database.

## Cursor — official Postgres MCP

After `docker compose up -d`:

```json
{
  "mcpServers": {
    "agent-blackboard": {
      "command": "npx",
      "args": [
        "-y",
        "@modelcontextprotocol/server-postgres",
        "postgresql://blackboard:blackboard@127.0.0.1:5433/blackboard"
      ]
    }
  }
}
```

See [`examples/cursor-mcp.json`](../examples/cursor-mcp.json).

**Prompting tip:** tell the agent to prefer `workspace_*` helpers over raw `INSERT` into `tasks` / `agent_runs`.

## Ghost + Hermes

```bash
ghost mcp start stdio
# register with Hermes:
# hermes mcp add ghost -- ghost mcp start stdio
```

Apply this repo's `schema/*.sql` to the Ghost database first.

## Safety

Read-only MCP profiles cannot claim tasks. For multi-agent writes, use a role with execute on `workspace_*` functions only if you wrap permissions; default dev compose is full superuser — **local only**.