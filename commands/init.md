# /init — Project Initialization

The most important skill. Conducts full project setup from zero.
Execute each step sequentially. Do NOT skip steps. Wait for user input where indicated.

## Steps

### Step 1: Project Info

Ask the user the following questions (wait for answers before proceeding):

- **Project name** — will be used for directory, repo, and all references
- **One-line description** — what the project does in one sentence
- **Target users** — who will use this product
- **Key constraint** — any hard constraint (e.g. "port 80 is occupied", "must run on ARM", "no Docker")
- **External port** — the port exposed to the host for the reverse proxy / entry point (e.g. 8080)

Store answers as variables: PROJECT_NAME, DESCRIPTION, TARGET_USERS, KEY_CONSTRAINT, EXTERNAL_PORT.

### Step 2: Stack Selection

Ask: "Describe your tech stack (backend, frontend, database, containerization). If unsure, I'll suggest based on your requirements."

Parse the response into variables:
- `BACKEND_STACK` — language + framework (e.g. "Go + Chi", "Node + Express")
- `FRONTEND_STACK` — framework or "none" (e.g. "React + Vite", "HTMX", "none")
- `DB_ENGINE` — database (e.g. "PostgreSQL", "SQLite")
- `CONTAINER_TOOL` — containerization (e.g. "Docker", "Podman", "none")

If the user is unsure or says "suggest":
- For APIs/microservices: suggest Go + Chi, PostgreSQL, Docker
- For full-stack apps: suggest Go + Templ + HTMX, PostgreSQL, Docker
- For CLI tools: suggest Go, SQLite, none
- Confirm the suggestion before proceeding.

### Step 3: Team Configuration

Ask: "Team size? Options: **full** (10 agents), **lean** (7 agents), **solo** (4 agents)"

Explain briefly:
- **full** (10 agents): Team Lead/PM, Tech Lead, Architect, Backend Dev, Frontend Dev, DBA, SRE/DevOps, QA, UI/UX, Tech Writer
- **lean** (7 agents): no UI/UX, no Tech Writer, no DBA — their responsibilities distributed to remaining agents
- **solo** (4 agents): Team Lead/PM, Full-stack Dev (backend-dev + frontend-dev combined), QA, Architect

Based on choice, generate `phase_1/TEAM.md` from the template:
- Set `{{TEAM_CONFIG}}` to chosen configuration (full/lean/solo)
- Fill `{{TEAM_TABLE}}` with the active agents table
- Fill `{{REDISTRIBUTION}}` with responsibility redistribution notes (for lean/solo) or "N/A — full team active" (for full)
- Fill `{{DECISION_HIERARCHY}}` with the decision hierarchy for the chosen team mode:
  - **full**: all 10 roles listed with their authority areas
  - **lean**: reassign DBA → Architect, Tech Writer → Tech Lead, UI/UX → Frontend Dev
  - **solo**: only Team Lead, Full-stack Dev, QA, Architect with combined responsibilities
- Note which agent definition files under `.claude/agents/` are active for this project

### Step 4: Product Interview

Conduct a structured interview about the product. Ask the following questions one group at a time. Wait for the user to answer before moving to the next group.

**Group 1 — Core:**
- What are the core features? (MVP — what makes it minimally usable)
- What are the non-goals? (explicitly out of scope for the entire project)

**Group 2 — Data & Auth:**
- What is the data model? (key entities and their relationships)
- Auth model? (anonymous, single-user, multi-user, SSO, etc.)

**Group 3 — Deployment & Constraints:**
- Deployment model? (self-hosted, cloud, SaaS, CLI)
- Any existing constraints? (occupied ports, existing services, compliance, performance targets)

After all groups answered, run the interview-checker from the toolbox:
- Verify all six areas are covered (features, non-goals, data, auth, deployment, constraints)
- If gaps found — ask targeted follow-up questions
- Repeat until all areas have concrete answers

Generate `PRODUCT.md` from interview results with sections: Overview, Core Features, Non-Goals, Data Model, Auth Model, Deployment, Constraints.

Run `/dual-review file PRODUCT.md`. Address any concerns before proceeding. If Codex is unavailable, the review falls back to self-review mode.

### Step 5: Phase Breakdown

Break PRODUCT.md into implementation phases:

- **Phase 1** = MVP core loop (one user can complete the primary workflow end-to-end)
- **Phase 2+** = collaboration, search, integrations, polish
- **Backlog** = everything else (nice-to-haves, future ideas)

Generate `PHASE_1.md` with:
- Goal statement (one sentence)
- Success criteria (how to verify phase is done)
- Ordered list of implementation steps
- Dependencies between steps
- Estimated complexity per step (S/M/L)

Run `/dual-review file PHASE_1.md`. Address any concerns before proceeding. If Codex is unavailable, the review falls back to self-review mode.

### Step 6: Task Decomposition

Decompose Phase 1 into subtasks following TDD methodology.

For each step in PHASE_1.md, create subtasks with:
- Unique ID (e.g. BE-1, FE-1, DB-1, INFRA-1)
- Title
- Description (what to implement)
- Test approach (what tests to write first)
- Dependencies (which other subtasks must be done first)
- Acceptance criteria

Generate `PHASE_1_TASKS.md` with all subtasks in a checklist format:
```
- [ ] BE-1: Title — description
  - Tests: ...
  - Depends on: —
  - AC: ...
```

Run interview-checker on Phase 1 tasks:
- Verify every feature in PHASE_1.md has corresponding subtasks
- Verify no orphan subtasks (all referenced dependencies exist)
- Verify TDD test descriptions are present for business logic tasks

After decomposition, count steps and subtasks per area. Store as:
- `BE_STEPS`, `BE_SUBTASKS` — backend step/subtask counts
- `FE_STEPS`, `FE_SUBTASKS` — frontend step/subtask counts
- `TOTAL_STEPS`, `TOTAL_SUBTASKS` — totals

### Step 7: Phase Structure & Infrastructure

Create the phase directory and project files:

```
phase_1/
  decisions/       # blocker resolutions (use DEC_TEMPLATE.md)
  reviews/         # review logs
  PROCESS.md       # from template
  PROGRESS.md      # from template
  NOTES.md         # from template
  TEAM.md          # generated in Step 3
  MEMORY.md        # from template (persistent context for /resume)
```

Create the `/specs/` directory structure:

```
specs/
  api/
    _conventions.md
  infra/
    docker.md
  db/
    (empty, populated during implementation)
  frontend/
    (empty, populated during implementation)
```

Write base specs:

**specs/api/_conventions.md:**
- HTTP method conventions
- URL naming conventions
- Request/response format (JSON structure, envelope, errors)
- Status code usage
- Pagination, filtering, sorting conventions
- Versioning strategy

**specs/infra/docker.md:**
- Base images
- Multi-stage build strategy
- Port mappings
- Volume mounts
- Environment variable conventions
- Health check conventions

Adapt both specs to the chosen stack (BACKEND_STACK, CONTAINER_TOOL).

### Step 8: Apply Stack

Read all agent files from `.claude/agents/`.

For each agent file and template file:
- Replace `{{PROJECT_NAME}}` with project name
- Replace `{{BACKEND_STACK}}` with actual backend stack
- Replace `{{FRONTEND_STACK}}` with actual frontend stack
- Replace `{{DB_ENGINE}}` with actual database engine
- Replace `{{CONTAINER_TOOL}}` with actual container tool
- Replace `{{EXTERNAL_PORT}}` with the external port from Step 1
- Replace `{{DESCRIPTION}}` with the one-line description
- Replace `{{TARGET_USERS}}` with target users
- Replace `{{KEY_CONSTRAINT}}` with the key constraint
- Replace `{{DATE}}` with current date
- Replace `{{PHASE_NUMBER}}` with `1`
- Replace `{{BE_STEPS}}`, `{{BE_SUBTASKS}}`, `{{FE_STEPS}}`, `{{FE_SUBTASKS}}`, `{{TOTAL_STEPS}}`, `{{TOTAL_SUBTASKS}}` with counts from Step 6
- Replace `{{AUTH_SCHEME_DESCRIPTION}}` with the auth model description from Step 4 interview (Group 2)
- Scan for any remaining `{{...}}` patterns and resolve them from collected context or ask the user

Update `CLAUDE.md` (or create if not exists) with project-specific rules:
- Project name and description
- Stack summary
- Active team configuration
- Key constraints
- Link to PRODUCT.md, PHASE_1.md, PHASE_1_TASKS.md
- TDD workflow reminder

### Step 9: First Commit

Stage all generated files:
- PRODUCT.md
- PHASE_1.md
- PHASE_1_TASKS.md
- phase_1/ (PROCESS.md, PROGRESS.md, NOTES.md, TEAM.md, MEMORY.md, decisions/, reviews/)
- specs/**
- CLAUDE.md
- Updated agent files

Commit with message: `"Phase 1: planning complete"`

Do NOT push unless the user explicitly asks.

### Step 10: Ready

Print a summary block:

```
=== Project initialized ===
Project:      {PROJECT_NAME}
Stack:        {BACKEND_STACK} / {FRONTEND_STACK} / {DB_ENGINE} / {CONTAINER_TOOL}
Team:         {TEAM_SIZE} ({N} agents)
Phase 1:      {X} steps, {Y} subtasks
Specs:        api/_conventions.md, infra/docker.md
===
```

Then suggest: **"Run /step to begin implementation of the first subtask."**
