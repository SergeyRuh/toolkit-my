---
name: architecture-review
description: Architecture review — generates ADR, checks module boundaries, SOLID principles, and dependency rules on existing codebase.
---

# Architecture Review

Comprehensive architecture analysis of the current codebase or design of architecture for a new product.

## Input

Either:
- PRD + existing codebase to analyze
- Just existing codebase (audit mode)

## Process

### Step 1: Architecture Decision Record

Use the **chief-architect** agent (via Agent tool):
```
"Analyze this project and produce ADR.
PRD: {PRD if available, or 'Analyze the current codebase at the current directory'}
Examine the project structure, config files, dependencies, and architectural patterns."
```

### Step 2: Parallel Quality Checks

Launch these 3 agents in parallel using the Agent tool:

**module-boundary-checker**:
```
"Check module boundary violations in this codebase. Look for imports that bypass barrel files (index.ts/index.py/__init__.py) and cross-module internal imports."
```

**solid-checker**:
```
"Check SOLID principles compliance in this codebase. Report violations for each principle with severity."
```

**dependency-rule-checker**:
```
"Check Clean Architecture dependency rule compliance. Ensure dependencies point inward only: UI → Application → Domain. Domain must not import from outer layers."
```

### Step 3: Synthesize

Combine all results into a unified architecture report:

1. ADR with technology recommendations
2. Module boundary violations found
3. SOLID principle violations
4. Dependency direction violations
5. Prioritized action items (CRITICAL → HIGH → MEDIUM → LOW)

### Step 4: Save

Save the combined report to `docs/architecture/review.md` using Write tool.

## Output Format

```markdown
# Architecture Review

## ADR Summary
{Key decisions and recommendations from chief-architect}

## Violations Found

### Critical
{Violations that must be fixed immediately}

### High Priority
{Architecture issues affecting maintainability}

### Medium Priority
{Code quality improvements}

### Low Priority
{Nice-to-have improvements}

## Action Items
1. [CRITICAL] {description + file + recommendation}
2. [HIGH] {description + file + recommendation}
...

## Recommended Next Steps
{Concrete refactoring plan}
```
