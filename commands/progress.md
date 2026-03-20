# /progress — Update Progress

Update all tracking files after a step or subtask is completed.

## Arguments

- No argument: detect the most recently completed subtask from git log and update accordingly
- `/progress BE-2`: update progress for a specific subtask ID

## Steps

### Step 1: Identify Completed Subtask

If an argument is provided, use that subtask ID.

If no argument:
- Read the last 5 git commits
- Find the most recent commit matching the pattern `"[{TASK_ID}] PHASE: ..."` (e.g. "[BE-2.3] GREEN: implement auth service")
- Extract the TASK_ID (the step part, e.g. BE-2)

If no subtask can be identified, ask the user: "Which subtask was just completed?"

### Step 2: Update PHASE_N_TASKS.md

Open the active `PHASE_{N}_TASKS.md`.
Find the subtask by ID and check it off:
- Change `- [ ] {TASK_ID}:` to `- [x] {TASK_ID}:`

Verify:
- The subtask was previously unchecked (warn if already checked)
- The file was actually modified (fail gracefully if subtask ID not found)

### Step 3: Update PROGRESS.md

Open or create `phase_{N}/PROGRESS.md`.

Update the progress table with:
- Subtask ID
- Status: DONE
- Completion timestamp
- Commit reference (short hash)

Update summary totals:
- Steps completed / total
- Subtasks completed / total
- Percentage complete

Format:

```markdown
# Phase {N} Progress

## Summary
- Steps: {X}/{Y} complete ({percent}%)
- Subtasks: {Z}/{W} complete ({percent}%)
- Last updated: {timestamp}

## Steps

| Step | Subtasks | Status |
|------|----------|--------|
| ... | X/Y done | {in progress / complete} |

## Subtask Log

| ID | Title | Status | Commit | Timestamp |
|----|-------|--------|--------|-----------|
| BE-1 | ... | DONE | abc1234 | 2026-03-20 |
| BE-2 | ... | DONE | def5678 | 2026-03-20 |
| BE-3 | ... | PENDING | — | — |
```

### Step 4: Update Memory

Update `phase_{N}/MEMORY.md` with:
- **Current State**: active phase, last completed step, next step, blockers
- **Session Notes**: any context the next `/resume` needs
- Update deferred review items if `/dual-review` added any

This ensures `/resume` can quickly restore context in a new session.

### Step 5: Commit Progress

Stage the modified tracking files:
- `PHASE_{N}_TASKS.md`
- `phase_{N}/PROGRESS.md`
- Any updated memory/notes files

Commit with message: `"Update progress: {TASK_ID} complete ({Z}/{W} subtasks)"`

Do NOT push unless the user explicitly asks.

### Step 6: Output Summary

Print a structured block:

```
=== Progress Updated ===
Completed:    {TASK_ID}: {TASK_TITLE}
Phase:        {N}
Subtasks:     {Z}/{W} ({percent}%)
Next:         {NEXT_TASK_ID}: {NEXT_TASK_TITLE}
Commit:       {short_hash} "Update progress: ..."
===
```

If all subtasks in the current phase are complete, instead print:

```
=== Phase {N} Complete ===
All {W} subtasks done.
Next: review PHASE_{N+1}.md or generate it from PRODUCT.md.
===
```
