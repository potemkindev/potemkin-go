# Toolbox: Completeness Validator

## Purpose
Bidirectional requirements traceability. Detects gaps, scope creep, and overengineering.

## When to Activate
- After Phase N implementation complete
- Before sign-off on a phase

## Checks

### Forward Traceability (requirements → code)
Every requirement in PRODUCT.md Phase N → has corresponding implementation.

### Reverse Traceability (code → requirements)
Every implemented feature → traces back to a requirement. Anything extra = scope creep.

### Depth Check
Implementation actually solves the requirement (not just paraphrasing the spec).

## Output
```json
{
  "status": "pass | fail",
  "requirements_total": N,
  "requirements_covered": N,
  "scope_creep": [],
  "missing_requirements": [],
  "shallow_implementations": [],
  "summary": "Summary in user's language"
}
```
