# Toolbox: Interview Completeness Checker

## Purpose
Validates that all aspects of requirements have been covered before creating a specification.

## When to Activate
- During `/init` (Step 4: Product Interview)
- Before starting a new phase
- When owner describes a new feature

## Dimensions to Check

1. **Feature Coverage**: every stated feature has substantive description
2. **Edge Cases**: error scenarios, empty states, concurrent access, invalid input
3. **Data Flow**: end-to-end paths from user action to stored state
4. **Security**: auth, authorization, input validation, data exposure
5. **Testing Adequacy**: acceptance criteria are testable and concrete

## Non-Substance Patterns (flag these)
- "To be discussed", "TBD", "later"
- Single-word answers without detail
- Generic approaches without specifics

## Output
```json
{
  "status": "complete | needs_more",
  "confidence": "high | medium | low",
  "coverage": {
    "features": {"covered": N, "total": N, "gaps": []},
    "edge_cases": {"covered": N, "total": N, "gaps": []},
    "data_flow": {"covered": N, "total": N, "gaps": []},
    "security": {"covered": N, "total": N, "gaps": []},
    "testing": {"covered": N, "total": N, "gaps": []}
  },
  "critical_gaps": [],
  "minor_gaps": [],
  "summary": "Summary in user's language"
}
```
