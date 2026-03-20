# {{PROJECT_NAME}} — Product Roadmap

{{DESCRIPTION}}

---

## Stack

| Layer | Technology |
|---|---|
| Backend | {{BACKEND_STACK}} |
| Frontend | {{FRONTEND_STACK}} |
| DB | {{DB_ENGINE}} |
| Deploy | {{CONTAINER_TOOL}} |

Decisions deferred until needed:
- (list premature decisions to avoid)

### Testing Minimum
- Phase 1: smoke tests on core flows + CRUD + key invariants
- Phase 2+: tests grow with features
- Run manually before each release. Automate when it hurts.

---

## Phase 1 — Core loop

**Goal:** (one sentence — what one user can do end-to-end)

### What we do
- (feature list — concrete, implementable)

### What we DON'T do
- (explicit exclusions — prevents scope creep)

### Data Model
```sql
-- (tables with types, constraints, FKs)
```

### Done Criteria
- (observable outcomes, not task completion)
- (user can do X → Y happens → Z is stored)

---

## Phase 2 — (next logical step)

**Goal:** (one sentence)

### What we do
### What we DON'T do
### Done Criteria

---

## Backlog (after confirmed usage)

| Feature | Value | Depends on |
|---|---|---|

---

## Principles

1. **Build a product, not a platform.** Each phase ends with something usable.
2. **Architecture decisions by evidence, not prediction.** No abstractions for future domains.
3. **Simplest solution that works.** Upgrade when it hurts.
4. **Phases are hypotheses, not commitments.** Backlog reviewed after each phase.
