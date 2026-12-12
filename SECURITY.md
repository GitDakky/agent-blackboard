# Security policy

## Supported versions

| Version | Supported |
|---------|-----------|
| `main` | Yes |

## Reporting a vulnerability

Please report security issues privately to the repository maintainers (add your security contact before public launch). Do not file public issues for exploit details.

## Scope

- SQL injection via agent-generated queries is the operator's responsibility when exposing raw SQL MCP.
- Default `docker-compose.yml` credentials are for **local development only**. Change them before any network exposure.

## Out of scope

This project is not a secrets manager. Do not store credentials in blackboard tables.