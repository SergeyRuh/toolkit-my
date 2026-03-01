---
name: quality-gate
description: Quick quality gate for changed files only — code review + security check before commit. Returns GO/NO-GO.
---

# Quality Gate

Quick pre-commit quality check on changed files only.

## Process

### Step 1: Identify Changed Files

Run `git diff --name-only` and `git diff --staged --name-only` to find modified files.
Also check `git status` for untracked files that might need review.

If no changes found, report "No changes to review" and exit.

### Step 2: Review Changed Files Only

Use the Agent tool to launch in parallel:

1. **code-reviewer**: `"Review ONLY these changed files for quality, bugs, and issues: {file list}. Focus on the diff, not the whole codebase."`

2. **security-first-checker**: `"Check ONLY these files for security vulnerabilities: {file list}. Look for injections, secrets, XSS, unsafe patterns."`

### Step 3: Quick Verdict

Based on results:

- **GO**: No critical or high issues found. Safe to commit.
- **NO-GO**: Critical or high issues found. Fix before committing.

## Output Format

```markdown
# Quality Gate: {GO / NO-GO}

## Files Reviewed
- {file1}
- {file2}
...

## Issues Found
- Critical: {count}
- High: {count}
- Medium: {count}
- Low: {count}

## Details (if NO-GO)
| File:Line | Severity | Issue | Fix |
|---|---|---|---|
| path:line | CRITICAL | description | recommendation |

## Recommendation
{GO: "Safe to commit." / NO-GO: "Fix these issues first: ..."}
```

## Guidelines
- Be fast — only review changed files, not the whole codebase
- Focus on critical/high issues for the GO/NO-GO decision
- Medium/low issues can be noted but don't block the commit
- If only documentation files changed (.md, .txt), auto-approve with GO
