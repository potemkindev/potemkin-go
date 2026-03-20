# /dual-review — Dual Review (Claude + Codex)

Send changes to the Codex MCP server for independent verification. This creates a two-agent review loop: Claude analyzes locally, Codex reviews independently, disagreements are resolved through structured dialogue.

## Arguments

- No argument: review uncommitted changes (staged + unstaged)
- `/dual-review branch`: review all changes on the current branch vs main/master
- `/dual-review plan`: review the current plan files (PRODUCT.md, PHASE_N.md, PHASE_N_TASKS.md)
- `/dual-review specs`: review new or updated spec files in /specs/
- `/dual-review file path/to/file [path2 ...]`: review specific files by path

## Prerequisites

- MCP server "codex" must be configured in `.mcp.json`
- If Codex is not available (MCP not configured or tool call fails):
  1. Print warning: `"⚠ Codex unavailable — falling back to self-review."`
  2. Claude performs the review independently using the same criteria and JSON format
  3. Present findings to the user for confirmation
  4. Skip dispute resolution cycle (no second agent to dispute with)
  5. Continue the workflow normally

## Workflow

### Step 1: Scope Detection

Determine what to review based on arguments:

**No argument (uncommitted changes):**
- Run `git diff` and `git diff --cached` to collect all changes
- If no changes found, check for recently committed but unpushed changes
- If still nothing, report "Nothing to review" and abort

**`branch` argument:**
- Detect the base branch (main or master)
- Run `git diff {base}...HEAD` to collect all branch changes
- Include list of changed files with `git diff --stat {base}...HEAD`

**`plan` argument:**
- Read PRODUCT.md, active PHASE_N.md, and PHASE_N_TASKS.md
- Collect their full contents as the review payload

**`specs` argument:**
- Find all new or recently modified files in /specs/ (use `git diff --name-only` or file modification time)
- Read their full contents as the review payload
- Use plan review criteria (completeness, consistency, clarity) applied to spec files

**`file` argument:**
- Read each specified file path
- Collect their full contents as the review payload
- Auto-detect review type: if file is under /specs/ use plan criteria, otherwise use code criteria

### Step 2: Prepare Review Prompt

Construct a structured prompt for Codex:

```
You are a code/plan reviewer. Review the following changes independently.

## Context
Project: {PROJECT_NAME}
Stack: {BACKEND_STACK} / {FRONTEND_STACK} / {DB_ENGINE}
Review type: {code|plan}

## Changes
{diff or plan content}

## Review Criteria
For code reviews:
- Correctness: logic errors, off-by-one, null handling
- Security: injection, auth bypass, data exposure
- Performance: N+1 queries, unnecessary allocations, missing indexes
- Conventions: naming, error handling, project patterns
- Tests: coverage gaps, missing edge cases

For plan reviews:
- Completeness: missing features, undefined behavior
- Consistency: contradictions between sections
- Feasibility: unrealistic scope, missing dependencies
- Clarity: ambiguous requirements, unclear acceptance criteria

## Response Format
Respond in JSON:
{
  "verdict": "APPROVED" | "NEEDS_REVISION",
  "concerns": [
    {
      "severity": "critical" | "major" | "minor" | "nit",
      "file": "path/to/file or section name",
      "line": line_number_or_null,
      "description": "what is wrong",
      "suggestion": "how to fix it"
    }
  ],
  "summary": "one-line overall assessment"
}
```

### Step 3: Send to Codex

Send the review prompt using `mcp__codex__codex` tool.

Parse the JSON response. If the response is not valid JSON:
- Extract what information is available
- Treat as NEEDS_REVISION with a single concern: "Response parsing failed"

### Step 4: Handle Verdict

**If APPROVED:**
- Log the review result
- Output summary and proceed

**If NEEDS_REVISION:**
For each concern:
1. Claude analyzes the concern independently
2. Classify as:
   - **Accept:** concern is valid, will fix
   - **Reject:** concern is incorrect or not applicable (must provide reasoning)
   - **Defer:** concern is valid but out of scope (add to NOTES.md)

If any concerns were rejected, send a follow-up via `mcp__codex__codex-reply`:
```
Reviewing your concerns:

Accepted: {list with brief acknowledgment}
Rejected: {list with reasoning for each}
Deferred: {list with justification}

Please re-evaluate rejected items. If you still disagree, explain why.
Updated verdict?
```

Parse the follow-up response. If still NEEDS_REVISION on rejected items:
- If Codex provides new compelling reasoning, accept
- If reasoning is the same, maintain rejection with final note

### Step 5: Cycle Limit

Maximum 3 review cycles (initial + 2 follow-ups).

If after 3 cycles there are still unresolved critical concerns:
- Escalate to the user: present both perspectives
- Let the user decide: accept, reject, or modify

Non-critical unresolved concerns after 3 cycles: log and proceed.

### Step 6: Apply Fixes

For accepted concerns:
- Make the fixes immediately
- Run tests to verify fixes don't break anything
- Stage the fixes

For deferred concerns:
- Add to NOTES.md with the tag `[DEFERRED-REVIEW]`
- Include the concern description and the subtask where it should be addressed

### Step 7: Output Summary

Print a structured block:

```
=== Dual Review Complete ===
Scope:        {uncommitted | branch | plan}
Verdict:      {APPROVED | APPROVED with fixes}
Cycles:       {N}
Concerns:     {X} total — {A} accepted, {R} rejected, {D} deferred
Fixes:        {list of accepted fixes applied, or "none"}
Deferred:     {list of deferred items, or "none"}
===
```

If the review was part of a `/step` execution, return control to the calling skill.
