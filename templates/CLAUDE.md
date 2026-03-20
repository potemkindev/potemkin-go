# Project Rules

## Language
- Chat and summaries: Russian
- Code, specs, technical files, commit messages: English

## TDD
All implementation follows TDD: tests first (RED), then code (GREEN), then refactor. No exceptions for business logic. Infrastructure-only steps (scaffolding, containers) are exempt.

## Commit Format
```
[BE-5.2] RED: security hash/verify/token tests
[FE-7.3] GREEN: TaskCard component with priority badge
```
Prefix = subtask number from PHASE_N_TASKS.md. Phase = RED | GREEN | REFACTOR.

## Infrastructure Constraints
- **Port {{EXTERNAL_PORT}}** — reverse proxy is the single external entry point.
- **All changes inside containers only** — no installations, no config changes on host.
- **No package installs on host** — only inside containers or for gitignored tooling.

## Specs as Source of Truth
`/specs/` files are the source of truth for implementation. Code must follow specs. If implementation reveals a spec gap — update spec first (with changelog), then code.

## Dual Review
Run `/dual-review` on all specs/docs/architecture decisions, and on high-risk implementation steps. See `phase_N/PROCESS.md` → "Dual Review Gate" for criteria.

## Scope Guard
Phase 1 boundaries — do NOT implement anything from Phase 2+ unless explicitly approved by owner. See PRODUCT.md "What we DON'T do" section.

## Decision Hierarchy
- API contracts (`/specs/api/`): Tech Lead (sole authority)
- System boundaries/layers: IT Architect
- DB schema/queries: DBA
- Test quality gates: QA
- Container/infra: SRE/DevOps
- Cross-layer conflicts: IT Architect → escalate to owner

Full agent definitions: `.claude/agents/`

## Process
Follow `phase_N/PROCESS.md` for Phase A (specs) → B (TDD) → C (review) workflow.
Track progress in `phase_N/PROGRESS.md`. Use `/resume`, `/step`, `/progress` skills.
