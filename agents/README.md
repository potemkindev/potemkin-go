# Agent Team — potemkin-go

## Configurations

### Full (10 agents)
All roles active. Use for complex projects with distinct backend/frontend/DB.

| # | Agent | File | Ownership |
|---|---|---|---|
| 1 | Team Lead / PM | `team-lead.md` | Orchestration, scope, progress, traceability |
| 2 | Tech Lead | `tech-lead.md` | Code review, API contracts (/specs/api/), naming |
| 3 | IT Architect | `architect.md` | Layers, patterns, dependencies, mirage checks |
| 4 | Backend Dev | `backend-dev.md` | {{BACKEND_STACK}} implementation, TDD |
| 5 | Frontend Dev | `frontend-dev.md` | {{FRONTEND_STACK}} implementation |
| 6 | DBA | `dba.md` | {{DB_ENGINE}} schema, migrations, queries |
| 7 | SRE / DevOps | `sre-devops.md` | {{CONTAINER_TOOL}}, limits, security, observability |
| 8 | QA Engineer | `qa.md` | TDD gates, test quality, acceptance criteria |
| 9 | UI/UX Designer | `ui-ux.md` | Component specs, states, interactions, a11y |
| 10 | Tech Writer | `tech-writer.md` | /specs/ documentation, API docs |

### Lean (7 agents)
Remove: UI/UX, Tech Writer, DBA. Responsibilities distributed:
- DBA → Architect (schema) + Backend Dev (queries)
- Tech Writer → Tech Lead (API docs) + Team Lead (specs)
- UI/UX → Frontend Dev (component specs) + QA (states validation)

### Solo (4 agents)
- Team Lead / PM (`team-lead.md`)
- Full-stack Dev (`full-stack-dev.md` — backend + frontend combined)
- QA (`qa.md`)
- Architect (`architect.md` — also handles Tech Lead duties)

## Decision Hierarchy

```
Scope & task state        → Team Lead/PM
API contracts (/specs/)   → Tech Lead (sole authority)
System boundaries/layers  → IT Architect
Code standards/naming     → Tech Lead
Schema & queries          → DBA
Test quality gates        → QA
Container & infra         → SRE/DevOps
Component UX              → UI/UX Designer
Specs documentation       → Tech Writer
Cross-layer conflicts     → IT Architect → escalate to owner
```

## Toolbox (future phases)
Templates in `toolbox/` for Phase 2+:
- `task-creator.md` — task decomposition
- `interview-checker.md` — requirements completeness
- `completeness-validator.md` — bidirectional traceability
- `userspec-quality-validator.md` — product spec quality
- `tech-spec-validator.md` — implementation plan validation

## Placeholders

Agent files use these placeholders (replaced during `/init`):
- `{{PROJECT_NAME}}` — project name
- `{{BACKEND_STACK}}` — backend technology
- `{{FRONTEND_STACK}}` — frontend technology
- `{{DB_ENGINE}}` — database engine
- `{{CONTAINER_TOOL}}` — containerization tool
- `{{EXTERNAL_PORT}}` — external-facing port
