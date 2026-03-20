# potemkin-go

Framework for building software products with Claude Code. Provides agent team, workflow skills, and project templates for structured product development.

## What it does

- **Structured planning**: Interview → Product spec → Phases → Task decomposition
- **Agent team**: 10 specialized roles (configurable: full/lean/solo)
- **TDD workflow**: Phase A (specs) → Phase B (TDD) → Phase C (review)
- **Dual review**: Independent Codex verification for high-risk changes
- **Progress tracking**: Automated progress updates and context recovery

## Quick Start

```bash
# 1. Create your project
mkdir my-app && cd my-app && git init

# 2. Clone potemkin-go and install
git clone https://github.com/potemkindev/potemkin-go.git /tmp/potemkin-go
/tmp/potemkin-go/install.sh .
rm -rf /tmp/potemkin-go

# 3. Start Claude Code and initialize
claude
> /init
```

## What gets installed

```
your-project/
├── .claude/
│   ├── agents/          # Agent role definitions
│   │   ├── team-lead.md
│   │   ├── tech-lead.md
│   │   ├── architect.md
│   │   ├── backend-dev.md
│   │   ├── frontend-dev.md
│   │   ├── dba.md
│   │   ├── sre-devops.md
│   │   ├── qa.md
│   │   ├── ui-ux.md
│   │   ├── tech-writer.md
│   │   └── toolbox/
│   └── commands/        # Slash commands
│       ├── init.md      # /init — full project setup
│       ├── resume.md    # /resume — context recovery
│       ├── step.md      # /step — execute next step
│       ├── progress.md  # /progress — update tracking
│       └── dual-review.md  # /dual-review — Codex verification
├── .mcp.json            # Codex MCP configuration
└── templates/           # Project file templates (used by /init)
    ├── CLAUDE.md        # Project rules
    ├── PRODUCT.md       # Product roadmap
    ├── PROCESS.md       # Phase A/B/C workflow
    ├── PROGRESS.md      # Progress tracking
    ├── NOTES.md         # Reminders & deferred items
    ├── MEMORY.md        # Persistent context for /resume
    ├── TEAM.md          # Team configuration (full/lean/solo)
    ├── decisions/
    │   └── DEC_TEMPLATE.md  # Blocker resolution template
    └── specs/           # Specification templates
```

## Skills

| Command | Description |
|---|---|
| `/init` | Full project setup: interview → product spec → phases → tasks |
| `/resume` | Restore context at session start |
| `/step` | Execute next step (Phase A → B → C) |
| `/step BE-3` | Execute specific step |
| `/progress` | Update all tracking files after step completion |
| `/dual-review` | Send to Codex for independent review |

## Team Configurations

### Full (10 agents)
All roles active. Best for complex projects with distinct backend/frontend/DB.

| Role | Responsibility |
|---|---|
| Team Lead / PM | Orchestration, scope, progress |
| Tech Lead | Code review, API contracts (sole authority) |
| IT Architect | Layers, patterns, mirage checks |
| Backend Dev | Backend implementation (TDD) |
| Frontend Dev | Frontend implementation |
| DBA | Schema, migrations, queries |
| SRE / DevOps | Containers, limits, security |
| QA | Test quality, TDD gates |
| UI/UX Designer | Component specs, states, a11y |
| Tech Writer | /specs/ documentation |

### Lean (7 agents)
No UI/UX, Tech Writer, DBA — their work distributed. Good for mid-size projects.

### Solo (4 agents)
Team Lead, Full-stack Dev, QA, Architect. Minimal overhead for small projects.

## Process

Each implementation step follows:

```
Phase A: Specification
  Team Lead → Tech Writer → Domain agents → Dual Review

Phase B: Implementation (TDD)
  QA gate → RED (tests) → GREEN (code) → REFACTOR

Phase C: Review
  Tier 1 (full) / Tier 2 (reduced) / Fast-track
```

See `phase_N/PROCESS.md` in your project for full details.

## Requirements

- [Claude Code](https://claude.com/claude-code) CLI
- [Codex](https://github.com/openai/codex) for dual-review (optional but recommended)
- Git

## Configuration

### MCP (Codex integration)
The installer creates `.mcp.json` with Codex server config. If you don't have Codex installed, dual-review will be skipped with a warning.

### Language
Default: Russian for chat, English for code/specs. Configurable during `/init`.

---

## How it works

A framework that turns Claude Code from "write me a function" into a full development team. A single Claude plays 4–10 specialist roles, following a formalized process: from stakeholder interview to production-ready code with tests and reviews.

### Installation

```
git clone potemkin-go → install.sh → copies into your project:
  .claude/agents/     — 11 role definition files
  .claude/commands/   — 5 slash commands
  templates/          — project file templates
  .mcp.json           — Codex connection for dual review
```

Then the user launches `claude` and runs `/init`.

---

### Phase 0: Initialization (`/init`)

10 steps, executed sequentially with user input:

```
Step 1:  Project name, description, target users, constraints, port
Step 2:  Stack (backend, frontend, DB, containerization)
Step 3:  Team size (full 10 / lean 7 / solo 4)
Step 4:  Product interview (3 question groups → PRODUCT.md → dual review)
Step 5:  Phase breakdown (Phase 1 = MVP → PHASE_1.md → dual review)
Step 6:  Task decomposition (→ PHASE_1_TASKS.md with checklist)
Step 7:  Create phase_1/ and specs/ directory structure
Step 8:  Substitute all {{PLACEHOLDER}} values in agent files and templates
Step 9:  First commit
Step 10: Done → suggests /step
```

**Result**: a fully specified project with plan, tasks, and specifications, ready for development.

---

### Main loop: `/step`

Every step goes through three mandatory phases:

#### Phase A: Specification (before code)

```
A1  Team Lead/PM       — verifies task scope vs PRODUCT.md
A2  Tech Writer        — creates/updates spec in /specs/
A3  Domain Agent       — validates spec (DBA for DB, Tech Lead for API, etc.)
A4  Dual Review        — if new specs → /dual-review specs
```

Key principle: **no code until there is a specification**. Spec = source of truth, code follows it.

#### Phase B: Implementation (TDD)

```
B0  Check              — does TDD apply? (infra/Docker = no, business logic = yes)
B1  QA                 — approves test plan
B2  Dev                — writes tests, they FAIL → commit [BE-3.1] RED: ...
B3  QA (RED gate)      — verifies test sufficiency
B4  Dev                — writes minimal code, tests PASS → commit [BE-3.1] GREEN: ...
B5  QA                 — runs full test suite (no regressions?)
B6  Dev                — refactor → commit [BE-3.1] REFACTOR: ...
```

Strict TDD: test first, then code, then refactor. Each stage = separate commit.

#### Phase C: Review

Three tiers based on risk:

| Change touches... | Tier | What happens |
|---|---|---|
| Schema, auth, cross-layer, infra | **Tier 1** | `/dual-review` (Claude + Codex) |
| Single endpoint, single component | **Tier 2** | Self-review checklist |
| Docs/tests/formatting only | **Fast-track** | Nothing, passes directly |

After review → automatically runs `/progress` → updates tracking → suggests next task.

---

### Dual Review (`/dual-review`)

Two-agent quality control process:

1. Claude collects context (diff / specs / plan)
2. Sends to Codex (OpenAI) via MCP
3. Codex returns JSON: verdict + concerns (severity/file/line/suggestion)
4. Claude analyzes each concern:
   - **Accept** → fixes it
   - **Reject** → argues with reasoning, sends reply
   - **Defer** → adds to NOTES.md with `[DEFERRED-REVIEW]` tag
5. Maximum 3 dialogue cycles
6. Unresolved critical concerns → escalated to user

Modes: `(uncommitted)`, `branch`, `plan`, `specs`, `file path/to/file`

If Codex is unavailable — falls back to self-review with the same criteria.

---

### Agent team

Claude switches between roles depending on the current step. Each agent has:
- **Identity** — who they are and what they own
- **Checklist** — what they verify
- **Output format** — JSON result structure
- **Boundaries** — what they do NOT do (to stay out of each other's domain)

#### Full (10 agents)

```
Team Lead/PM    — orchestration, scope, progress, blocker escalation
Tech Lead       — code review, API contracts (sole authority on /specs/api/)
Architect       — layers, patterns, dependencies, mirage checks (does the file exist?)
Backend Dev     — backend implementation following TDD
Frontend Dev    — frontend implementation
DBA             — schema, migrations, indexes, queries
SRE/DevOps      — containers, limits, security, healthchecks
QA              — TDD gates, test quality, acceptance
UI/UX           — components, states (empty/loading/error/filled), a11y
Tech Writer     — specifications in /specs/
```

#### Lean (7) — UI/UX, Tech Writer, DBA removed, responsibilities distributed

#### Solo (4) — Team Lead, Full-stack Dev, QA, Architect

#### Decision hierarchy

```
API contracts         → Tech Lead (sole authority)
System boundaries     → Architect
DB schema             → DBA
Test quality          → QA
Infra/Docker          → SRE/DevOps
Cross-layer conflicts → Architect → escalate to owner
```

---

### Toolbox (validators)

5 helper agents, activated at specific moments:

| Validator | When | What it checks |
|---|---|---|
| interview-checker | `/init` Step 4 | 5 dimensions: features, edge cases, data flow, security, testability |
| userspec-quality-validator | After PRODUCT.md | Completeness, contradictions, testability of criteria |
| tech-spec-validator | After PHASE_N.md | Requirements coverage, sequencing, wave conflicts |
| task-creator | Step 6 | Decomposition into atomic TDD-compatible subtasks |
| completeness-validator | End of phase | Bidirectional traceability: requirements ↔ code |

---

### Context and recovery

#### `/resume` — start of a new session

Reads 7 sources at once:
1. `phase_N/PROGRESS.md` — where we are
2. `phase_N/MEMORY.md` — previous session context
3. `phase_N/NOTES.md` — reminders and deferred questions
4. `git log -15` — recent commits
5. `specs/` — which specs exist
6. `phase_N/PROCESS.md` — process rules
7. `PHASE_N_TASKS.md` — next task

Outputs a structured status block and suggests continuing.

#### `/progress` — after completing a subtask

1. Identifies completed task from git log (format `[BE-3.1] GREEN: ...`)
2. Checks off `- [ ]` → `- [x]` in PHASE_N_TASKS.md
3. Updates table in PROGRESS.md
4. Updates MEMORY.md (state, next task)
5. Commits progress
6. Shows status and suggests next task

---

### Project file structure (after initialization)

```
my-project/
├── CLAUDE.md                    # Project rules
├── PRODUCT.md                   # Product roadmap
├── PHASE_1.md                   # Phase 1 technical plan
├── PHASE_1_TASKS.md             # Subtask checklist
├── phase_1/
│   ├── PROCESS.md               # Process (Phase A/B/C, tiers, dual review gate)
│   ├── PROGRESS.md              # Progress (tables, logs)
│   ├── MEMORY.md                # Context for /resume
│   ├── NOTES.md                 # Reminders, deferred items
│   ├── TEAM.md                  # Team configuration
│   ├── decisions/               # DEC_001.md, DEC_002.md...
│   └── reviews/                 # Review logs
├── specs/
│   ├── api/_conventions.md      # HTTP, errors, pagination
│   ├── api/auth.md, tasks.md... # Per-endpoint specs
│   ├── db/schema.md             # Database schema
│   ├── frontend/routing.md      # Routes
│   ├── infra/docker.md          # Containers
│   ├── security/auth.md         # Security
│   └── ui_ux/states.md          # UI states
├── .claude/
│   ├── agents/                  # Role definitions
│   └── commands/                # Slash commands
└── .mcp.json                    # Codex MCP
```

---

### Overall flow

```
/init                           — once, creates everything
  ↓
/step                           — repeat for each task
  Phase A (spec) → Phase B (TDD) → Phase C (review) → /progress
  ↓
/resume                         — at the start of each new session
  ↓
/step                           — continue
  ...
  ↓
Phase N Complete → generate PHASE_N+1.md → /step → ...
```

**Core idea**: one Claude = an entire team, but with a formalized process so it doesn't hallucinate architecture — it follows specifications, validates itself through TDD and dual review, and leaves a trace for the next session.
