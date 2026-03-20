# Phase {{PHASE_NUMBER}} — Process Definition

## Team
See `.claude/agents/README.md` for roles and configuration.

## Execution Order
Configure per phase: sequential, or parallel with sync point.
Example: Backend Steps 1-6 → SYNC → Backend 7+ and Frontend 1+ in parallel.

## Fast-Track Path
Low-risk subtasks skip full process:
- Doc-only, test-only, isolated refactors, UI copy changes
- Process: Dev → Tech Lead → commit

**Cannot touch:** API contracts, DB schema, auth, shared components, infra, cross-layer.

## Acceptance Authority
- Step-level: Team Lead/PM
- Scope disputes: escalate to Owner
- Owner is final authority on all blockers

## Process Per Step

### Phase A: Specification (before code)
```
A.1  Team Lead/PM    → Pick step, verify scope vs PRODUCT.md
A.2  Tech Writer     → Draft/update specs in /specs/
A.3  DBA             → Validate DB spec (if DB touched)
A.4  Tech Lead       → Validate API spec (contract authority)
A.5  IT Architect    → Validate architecture + mirage check
A.6  UI/UX           → Prepare UX spec (if frontend)
A.7  SRE/DevOps      → Prepare infra config (if infra)
```

### Dual Review Gate
`/dual-review` at two points: after Phase A (specs) and after Phase C (high-risk code).

#### After Phase A: any new/updated spec file
#### After Phase C — high-risk steps only:

| Criteria | Why |
|---|---|
| Security (crypto, auth, cookies) | Vulnerability = critical bug |
| Schema/migrations (hard to reverse) | DDL mistakes expensive after data |
| Complex business logic (invariants) | Bugs in core logic cascade |
| Cross-system contracts (types) | Desync = bugs everywhere |
| Irreversible operational risk | Bad downgrade = data loss |

#### Does NOT apply to:
- CRUD without invariants/permissions/side effects
- Presentational UI following specs
- Refactoring, doc/test-only changes

**Note:** if a "simple" step reveals complexity — escalate to dual-review.

### Phase B: Implementation (TDD)
```
B.1  QA              → Validate test plan (RED gate)
B.2  Dev             → Write tests (RED) → commit
B.3  QA              → Confirm tests sufficient
B.4  Dev             → Write code (GREEN) → commit
B.5  Dev             → Refactor → commit (if changes)
```

### Phase C: Review

#### Tier 1 — Full (cross-layer, schema, infra, auth, shared)
Tech Lead → Architect → DBA → SRE → UI/UX (conditional) → QA → Team Lead

#### Tier 2 — Reduced (isolated changes)
Tech Lead → QA → Team Lead

#### Fast-track (docs, tests)
Dev → Tech Lead → commit

### Review SLA
Decisions within same step cycle. Unresolved → Team Lead → Owner.
WIP limit: max 2 steps in Phase C simultaneously.

### Blocker Handling
```
Critical → blocks step, escalate to owner
Major    → dev fixes, re-review by same agent
Minor    → fix in refactor or next step

Owner resolves → decision logged in decisions/DEC_NNN.md
```

## Commit Strategy
One commit per subtask (or related group). Format: `[XX-N.N] PHASE: description`

## Change Classification Matrix

| Change touches... | Review tier |
|---|---|
| DB schema or migration | Tier 1 + DBA |
| API contract (/specs/api/) | Tier 1 + Tech Lead |
| Auth/security | Tier 1 + SRE |
| Container/infra | Tier 1 + SRE |
| Shared components | Tier 1 |
| Cross-layer | Tier 1 + Architect |
| Isolated endpoint | Tier 2 |
| Isolated component | Tier 2 |
| Tests only | Fast-track |
| Docs only | Fast-track |
