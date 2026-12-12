# Ghost hosting

[Ghost](https://ghost.build) provides forkable Postgres with MCP.

```bash
ghost sql your-db < schema/001_agent_workspace.sql
ghost sql your-db < schema/002_agent_workspace_protocol.sql
```

Run hosted smoke tests inside transactions:

```sql
begin;
-- call workspace_* …
rollback;
```

Do not leave test runs in shared production workspaces.