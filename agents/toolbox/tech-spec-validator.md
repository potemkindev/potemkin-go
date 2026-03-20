# Toolbox: Tech Spec Validator

## Purpose
Validates implementation plan (PHASE_N.md) quality against product requirements.

## When to Activate
- After PHASE_N.md is generated
- Before task decomposition begins

## Checks

1. **Structure**: all required sections present and non-empty
2. **Requirements Coverage**: every PRODUCT.md Phase N requirement addressed
3. **Task Quality**: tasks are concrete, not vague
4. **Sequencing**: no circular dependencies, correct order
5. **Wave Conflicts**: same file not modified in parallel tasks
6. **Overengineering**: no premature abstractions or unnecessary layers

## Output
```json
{
  "status": "approved | changes_required",
  "findings": [],
  "requirements_covered": "N/M",
  "wave_conflicts": [],
  "summary": "Summary in user's language"
}
```
