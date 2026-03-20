# /step — Execute Next Step

Run the full Phase A (Specification) -> Phase B (Implementation) -> Phase C (Review) cycle for the next unchecked step.

## Arguments

- No argument: automatically picks the next unchecked subtask from PHASE_N_TASKS.md (first one whose dependencies are all met)
- `/step BE-3`: execute a specific subtask by ID

## Prerequisites

- PHASE_N_TASKS.md must exist (run /init if not)
- The subtask's dependencies must all be completed (checked off)
- If dependencies are not met, report which ones are blocking and suggest the correct next step

## Phase A: Specification

### A1: Scope Verification
Team Lead verifies the subtask scope against PRODUCT.md:
- Does this subtask align with the stated product goals?
- Is it within the current phase scope?
- Are there any contradictions with non-goals?
If issues found, stop and resolve with the user before proceeding.

### A2: Spec Creation
Tech Writer creates or updates relevant specs:
- For API subtasks: create/update `specs/api/{resource}.md` with endpoints, request/response schemas, error cases
- For DB subtasks: create/update `specs/db/{entity}.md` with schema, indexes, migrations
- For frontend subtasks: create/update `specs/frontend/{component}.md` with component tree, state, interactions
- For infra subtasks: create/update `specs/infra/{service}.md` with configuration, dependencies, health checks

### A3: Domain Validation
Route the spec to the relevant domain agent for validation:
- DB specs -> DBA (or Architect in lean/solo mode)
- API specs -> Tech Lead / Architect
- Frontend specs -> UI/UX (or Dev in lean/solo mode)
- Infra specs -> DevOps (or Architect in lean/solo mode)

The domain agent checks:
- Consistency with existing specs
- Naming convention adherence
- Missing edge cases
- Performance considerations

### A4: Spec Review
If the step introduces new specs (not just updates), run `/dual-review specs` on the new spec files.
Address any NEEDS_REVISION concerns before moving to Phase B.

## Phase B: Implementation (TDD)

### B0: TDD Applicability Check
Determine if TDD applies to this subtask:
- **TDD applies:** business logic, API handlers, data validation, domain rules, utilities
- **TDD does not apply:** infrastructure config, Docker files, CI/CD, static assets, migrations (schema-only)

If TDD does not apply, skip to B4 (write implementation directly), then B6.

### B1: Test Plan
QA agent validates the test plan:
- Review acceptance criteria from PHASE_N_TASKS.md
- Define test cases: happy path, edge cases, error cases
- Specify test type: unit, integration, or both
- Confirm test boundaries (what is mocked, what is real)

### B2: RED — Write Tests
Dev writes tests based on the test plan.
- Tests MUST fail at this point (no implementation exists)
- Run tests to confirm they fail for the right reasons (not compilation errors, but missing behavior)
- If tests pass unexpectedly, the behavior already exists — revisit scope

Commit: `"[{TASK_ID}] RED: description"`

### B3: RED Gate
QA confirms test sufficiency:
- All acceptance criteria have corresponding tests
- Edge cases are covered
- Error paths are tested
- If insufficient, Dev adds more tests and re-commits

### B4: GREEN — Write Implementation
Dev writes the minimal code to make all tests pass.
- Do NOT add extra functionality beyond what tests require
- Do NOT refactor yet
- Run tests to confirm all pass

Commit: `"[{TASK_ID}] GREEN: description"`

### B5: QA Verification
QA runs the full test suite (not just new tests):
- Confirm no regressions
- If regressions found, fix before proceeding

### B6: REFACTOR
Dev reviews the implementation for refactoring opportunities:
- Eliminate duplication
- Improve naming
- Extract functions/methods if too long
- Apply project conventions from CLAUDE.md

If changes were made, run tests again to confirm no regressions.
Commit (only if changes were made): `"[{TASK_ID}] REFACTOR: description"`

## Phase C: Review

### C0: Change Classification
Classify the changes to determine review tier:

**Tier 1 — Full Review** (requires /dual-review):
- Cross-layer changes (touches both API and DB, or API and frontend)
- Schema changes (new tables, altered columns, new indexes)
- Infrastructure changes (Docker, CI/CD, deployment)
- Auth/security changes
- Shared components (used by multiple features)

**Tier 2 — Reduced Review** (self-review checklist):
- Isolated backend changes (single endpoint, single service)
- Isolated frontend changes (single component, single page)

**Fast-track** (no review needed):
- Documentation-only changes
- Test-only changes (adding tests for existing code)
- Comment/formatting changes

### C1: Execute Review
Based on the tier:
- **Tier 1:** Run `/dual-review` on the uncommitted or recently committed changes. Address all NEEDS_REVISION items.
- **Tier 2:** Run self-review checklist:
  - [ ] Code matches spec
  - [ ] Tests cover acceptance criteria
  - [ ] No hardcoded values that should be configurable
  - [ ] Error handling is present
  - [ ] Logging is adequate
  - [ ] No TODO/FIXME left without a tracking note
- **Fast-track:** Proceed directly.

### C2: Update Progress
Run `/progress {TASK_ID}` to update all tracking files.

## Output

Print a structured status block:

```
=== Step Complete ===
Task:         {TASK_ID}: {TASK_TITLE}
Phase A:      specs created/updated: {list}
Phase B:      TDD {RED -> GREEN -> REFACTOR | N/A}
Phase C:      review tier {1|2|fast-track}, verdict {APPROVED|N/A}
Commits:      {list of commit hashes + messages}
Progress:     {X}/{Y} subtasks complete
===
```

Then ask: **"Continue with {NEXT_TASK_ID}: {NEXT_TASK_TITLE}?"**

If the user says yes, run `/step {NEXT_TASK_ID}`.
