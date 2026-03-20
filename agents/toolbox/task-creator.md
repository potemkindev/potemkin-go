# Toolbox: Task Creator

## Purpose
Decomposes a phase specification into implementation subtasks with TDD anchors.

## When to Activate
- During `/init` (Step 6: Task Decomposition)
- When starting a new phase (Phase 2+)

## Process

1. Read PHASE_N.md (implementation plan)
2. Read PRODUCT.md (requirements and constraints)
3. Group work into logical steps (backend steps, frontend steps)
4. For each step, create subtasks that are:
   - Atomic (1-3 files changed)
   - Independently committable
   - TDD-compatible (test → code → refactor)

## Subtask Format
```markdown
- [ ] N.N: `path/to/file` — description of what to implement
```

## TDD Marking
- Tests: `→ **RED**`
- Implementation: `→ **GREEN**`
- Refactoring: `→ **REFACTOR**` (optional, only if needed)

## Rules
- Each subtask = one commit
- Group related subtasks into steps
- Specify dependencies between steps
- Backend before frontend (API must exist before UI consumes it)
- Infrastructure before business logic
