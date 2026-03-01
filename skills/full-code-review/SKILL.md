---
name: full-code-review
description: Comprehensive code review — runs all quality checkers in parallel, produces unified report with prioritized findings.
---

# Full Code Review

Run ALL quality checkers in parallel and produce a unified report.

## Process

### Step 1: Launch All Checkers in Parallel

Use the Agent tool to launch ALL of these simultaneously in a single message:

1. **code-reviewer**: `"Review the codebase for quality, security, performance, maintainability. Focus on the most impactful issues."`

2. **solid-checker**: `"Check SOLID principles compliance in this codebase."`

3. **atomic-functions-checker**: `"Check function atomicity — functions should do one thing, be small and testable."`

4. **security-auditor**: `"Perform comprehensive OWASP Top 10 security audit of this codebase."`

5. **security-first-checker**: `"Check for security vulnerabilities — SQL injection, XSS, secrets in code, unsafe dependencies."`

6. **tdd-compliance-checker**: `"Check TDD compliance — test coverage, test quality, missing tests, contract tests."`

7. **module-boundary-checker**: `"Check module boundary violations — imports should go through public API only."`

8. **dependency-rule-checker**: `"Check dependency direction rule — dependencies must point inward to domain."`

### Step 2: Collect Results

Wait for all 8 agents to complete. Collect their findings.

### Step 3: Unified Report

Merge all findings and deduplicate (same issue found by multiple checkers = one entry).

Classify by priority:
- **CRITICAL**: Security vulnerabilities, data breaches, injection risks
- **HIGH**: Architecture violations, missing tests for critical paths, SOLID violations
- **MEDIUM**: Code quality issues, function atomicity, naming
- **LOW**: Style, minor improvements

## Output Format

```markdown
# Full Code Review Report
**Date**: {current date}
**Project**: {project name}

## Summary
- **Overall Health**: {score}/10
- **Critical Issues**: {count}
- **High Issues**: {count}
- **Medium Issues**: {count}
- **Low Issues**: {count}

## Critical Issues
{Findings from security-auditor, security-first-checker}

| # | File:Line | Issue | Checker | Fix |
|---|---|---|---|---|
| 1 | path:line | description | security-auditor | recommendation |

## High Priority
{Findings from solid-checker, dependency-rule, module-boundary}

## Medium Priority
{Findings from code-reviewer, atomic-functions}

## Low Priority
{Remaining findings}

## Test Coverage
{Findings from tdd-compliance-checker}

## Action Items (prioritized)
1. [CRITICAL] {fix description}
2. [HIGH] {fix description}
...
```

Save report to `docs/reviews/full-review-{date}.md` using Write tool.
