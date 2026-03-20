# API Conventions

> Last updated: {{DATE}}
> Approved by: Tech Lead

## Base URL
All API endpoints are prefixed with `/api/`.

## Authentication
{{AUTH_SCHEME_DESCRIPTION}}

## Error Format
All errors return a consistent JSON envelope:
```json
{
  "detail": "Human-readable error message"
}
```

For validation errors:
```json
{
  "detail": [
    {"loc": ["body", "field_name"], "msg": "error description", "type": "error_type"}
  ]
}
```

## HTTP Status Codes
| Code | Meaning |
|---|---|
| 200 | Success |
| 201 | Created |
| 204 | Deleted (no body) |
| 400 | Bad request (validation, business rule) |
| 401 | Not authenticated |
| 404 | Not found OR not authorized (information hiding) |
| 409 | Conflict (duplicate) |
| 500 | Server error |

**Note:** 403 is never used — return 404 for unauthorized access (information hiding).

## DateTime Format
- All timestamps: ISO 8601 with timezone (`2026-03-20T14:30:00Z`)
- Storage: timezone-aware (TIMESTAMPTZ or equivalent)
- Server stores UTC, clients convert for display

## ID Format
- Integer IDs (BIGSERIAL or equivalent)
- Exposed in API as numbers, not strings

## Pagination
(define when needed — not in Phase 1 if dataset is small)

## Sorting / Filtering
(define per endpoint as needed)

## Cross-references
- Related: individual endpoint specs in /specs/api/

## Changelog
- {{DATE}}: Initial version
