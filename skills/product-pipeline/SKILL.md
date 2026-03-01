---
name: product-pipeline
description: Full Product Pipeline — generates PRD, API spec, security requirements, UX flows, and evaluation strategy in sequence.
---

# Product Pipeline

Orchestrate the full product definition process, from business idea to complete product documentation.

## Input

Either:
- Research results (from `/research` cascade)
- Business idea description
- Existing project to analyze and document

## Process

### Step 1: PRD Generation

Use the **cpo-prd-generator** agent (via Agent tool):
```
"Generate PRD for: {business idea}.
Research context: {research results if available}.
ICP: {icp if available}.
Project context: {any additional context}"
```

Review the PRD output. Ask the user if they want to adjust epics or user stories before continuing.

### Step 2: API Specification

Use the **api-spec-architect** agent:
```
"Design REST API for this PRD:
Epics: {paste epics from Step 1}
User Stories: {paste user stories from Step 1}"
```

### Step 3: Security Requirements

Use the **security-compliance** agent:
```
"Define security requirements for this product:
PRD Summary: {paste product vision + problem statement}
API Endpoints: {paste key endpoints from Step 2}"
```

### Step 4: UX Flows

Use the **ux-flow-architect** agent:
```
"Generate UX flows for these user stories:
{paste user stories from Step 1}"
```

### Step 5: Evaluation Strategy

Use the **evals-architect** agent:
```
"Define success metrics and test strategy for:
Product: {paste product vision}
Success Metrics: {paste success metrics from Step 1}"
```

Steps 3, 4, and 5 can be launched in parallel (they're independent).

### Step 6: Save All Artifacts

Save each output to the project using Write tool:
- `docs/product/prd.md` — PRD
- `docs/product/api-spec.yaml` — OpenAPI spec
- `docs/product/security.md` — Security requirements
- `docs/product/ux-flows.md` — UX flows
- `docs/product/evals.md` — Evaluation strategy

## Output

Present a summary of all generated artifacts with key highlights.
Suggest next step: `/arch-review` for architecture design.
