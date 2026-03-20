# Infrastructure

> Last updated: {{DATE}}
> Approved by: SRE/DevOps

## Overview
{{PROJECT_NAME}} runs as containers orchestrated by {{CONTAINER_TOOL}}.

## Service Architecture

| Service | Image/Build | Role | Depends On |
|---|---|---|---|
| reverse-proxy | (caddy/nginx/traefik) | Single external entry point | backend, frontend |
| backend | Build from ./backend | API server | database |
| frontend | Build from ./frontend | Web UI | backend |
| database | {{DB_ENGINE}} image | Data store | — |

## Networking

| Service | In-Container | Host Binding | Purpose |
|---|---|---|---|
| reverse-proxy | 0.0.0.0:{{EXTERNAL_PORT}} | 0.0.0.0:{{EXTERNAL_PORT}} | External entry |
| backend | 0.0.0.0:BACKEND_PORT | 127.0.0.1:BACKEND_PORT | Dev only |
| frontend | 0.0.0.0:FRONTEND_PORT | 127.0.0.1:FRONTEND_PORT | Dev only |
| database | 0.0.0.0:DB_PORT | NOT exposed | Internal only |

## Resource Limits (Dev)

| Service | Memory | CPU | Pids |
|---|---|---|---|
| (per service) | | | |

## Security

- Non-root users in all containers
- no-new-privileges on all services
- .env in .gitignore, .env.example committed
- Secrets via environment variables only
- Internal services not exposed to host

## Healthchecks

| Service | Test | Interval | Start Period |
|---|---|---|---|
| (per service) | | | |

## Changelog
- {{DATE}}: Initial version
