# Access & Credentials

## Required Environment Variables

This agent requires **no environment variables** for core operation.

The Official Joke API is fully public — no API key, no OAuth, no registration needed.

## Optional Environment Variables

| Variable | Purpose | Default |
|---|---|---|
| `PG_CONNECTION_STRING` | PostgreSQL connection (unused by this agent) | — |
| `ORG_ID` | Organisation ID for multi-tenant DB use (unused) | — |
| `AGENT_ID` | Agent ID for DB writes (unused) | — |

## No Secrets Required

This is one of the simplest possible agents — it calls a public API and sends a message. Deploy with confidence, no secrets management needed.
