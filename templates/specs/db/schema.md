# Database Schema

> Last updated: {{DATE}}
> Approved by: DBA

## Overview
{{DB_ENGINE}} schema for {{PROJECT_NAME}}.

## Type Conventions
| Convention | Choice | Rationale |
|---|---|---|
| Primary keys | (BIGSERIAL / UUID / etc.) | |
| Timestamps | (TIMESTAMPTZ / DATETIME / etc.) | Always timezone-aware |
| Text fields | (VARCHAR(N) with limits / TEXT) | |
| Sort order | (BIGINT with gap strategy / etc.) | |

## Tables

(generated during planning — one section per entity)

## Indexes

| Index | Table | Columns | Type | Justification |
|---|---|---|---|---|
| (each index with reason) | | | | |

## FK Behavior

| FK | ON DELETE | Rationale |
|---|---|---|
| (each foreign key) | | |

## Key Invariants

(business rules enforced at DB or service level)

## Changelog
- {{DATE}}: Initial version
