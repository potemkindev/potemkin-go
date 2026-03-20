# /resume — Context Recovery

Restore full project context at the start of a new session.
This skill reads all tracking files and presents a structured status so work can continue immediately.

## When to Use

Run `/resume` at the beginning of every new conversation or after a long break.
It replaces manual context-gathering — never ask the user "where were we?"

## Steps

### Step 1: Find Active Phase

Look for `phase_*/PROGRESS.md` files in the project root.
- If multiple phases exist, the active phase is the one with unchecked items
- If no PROGRESS.md exists, check for `PHASE_*_TASKS.md` files instead
- If nothing found, report: "No active phase found. Run /init to set up the project."

Store the active phase number as `ACTIVE_PHASE`.

### Step 2: Read Progress

Read `phase_{ACTIVE_PHASE}/PROGRESS.md`:
- Extract the step/subtask status table
- Count completed vs total steps
- Count completed vs total subtasks
- Identify the last completed step and next pending step

If PROGRESS.md does not exist but PHASE_{N}_TASKS.md does:
- Parse the task checklist directly
- Count `- [x]` (done) vs `- [ ]` (pending)

### Step 3: Read Memory & Notes

Read `phase_{ACTIVE_PHASE}/MEMORY.md` (if exists):
- Extract current state (last step, next step, blockers)
- Extract key decisions and learned patterns
- Extract deferred review items
- Extract session notes from previous session

Read `phase_{ACTIVE_PHASE}/NOTES.md` (if exists):
- Extract any reminders or deferred items
- Extract any blockers or open questions
- Note items tagged with urgency markers

If neither file exists, skip and note "No pending reminders."

### Step 4: Recent Git History

Run `git log --oneline -15` to get the last 15 commits.
Extract:
- Last 5 commit messages for the summary
- Full 15 for context awareness
- Note any commits that look like incomplete work (e.g. "WIP", "fixup")

### Step 5: Specs Inventory

List the `specs/` directory recursively.
- Note which spec files exist
- Note any empty directories (areas not yet specified)

### Step 6: Read Process Definition

Read `phase_{ACTIVE_PHASE}/PROCESS.md` (if exists):
- Extract the current process rules
- Note any project-specific overrides
- Note review tier thresholds

If `phase_{ACTIVE_PHASE}/PROCESS.md` does not exist, check root `PROCESS.md`. If neither exists, note "Using default process."

### Step 7: Find Next Task

Open `PHASE_{ACTIVE_PHASE}_TASKS.md`.
- Find the first unchecked subtask (`- [ ]`)
- Read its full description, dependencies, and acceptance criteria
- Verify all dependencies are checked off (if not, find the first subtask whose dependencies are all met)

Store as `NEXT_TASK`.

## Output

Print a structured status block:

```
=== Context Restored ===
Phase:        {ACTIVE_PHASE}
Progress:     {X}/{Y} steps, {Z}/{W} subtasks
Last done:    {LAST_STEP_ID}: {LAST_STEP_TITLE}
Next:         {NEXT_TASK_ID}: {NEXT_TASK_TITLE}
Specs:        {list of spec files}
Last commits: {5 most recent commit messages}
Reminders:    {pending items from NOTES.md or "none"}
===
```

Then ask: **"Continue with {NEXT_TASK_ID}: {NEXT_TASK_TITLE}?"**

If the user says yes, proceed to run `/step {NEXT_TASK_ID}`.
