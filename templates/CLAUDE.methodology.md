## Dev Toolkit Methodology

### 5 Questions Before Code (MANDATORY)

Before writing ANY code, ask yourself:

1. **Type**: Sync or Job? (Operation > 2s = async Job with polling)
2. **TDD**: What test will I write first?
3. **Contract**: What is the data schema? (Pydantic/Zod/type hints)
4. **Security**: Are there vulnerabilities? (injections, secrets, PII)
5. **Failure**: What happens if a dependency fails?

### Iron Invariants

| Invariant | Description |
|-----------|-------------|
| **Async-First** | API doesn't wait for heavy ops > 2s. Returns job ID or streaming. |
| **Contract-First** | Schema first, then code. |
| **Restart-Safe** | State only in DB/FileSystem. Server restart is safe. |
| **Idempotency** | Request retry is safe (use idempotency keys). |
| **Resilience** | External calls = Timeout + Retry + Circuit Breaker. |

### Code Principles

- **TDD**: Red → Green → Refactor. No test = No feature.
- **Atomic Functions**: One function = One task. Max 20 lines. If there's "and", split it.
- **Security First**: Validate all inputs. Secrets in ENV only. Sanitize logs.
- **Contract-First**: Schema before implementation.

### Definition of Done

- [ ] Schema defined (Pydantic/Zod/types)
- [ ] Functions are small and pure
- [ ] Tests written BEFORE implementation and passing
- [ ] Input validation, secrets in ENV
- [ ] Heavy logic has timeout, external calls wrapped
- [ ] Error states handled, retry available
- [ ] Type check passes
- [ ] Lint passes

### Available Agents

Run agents with Claude Code's Agent tool:

**Research**: blue-ocean-scanner, icp-profiler, transformation-calculator, economics-validator, emotional-mapper
**Product**: cpo-prd-generator, api-spec-architect, integration-architect, security-compliance, ux-flow-architect, evals-architect
**Engineering**: chief-architect, code-reviewer
**Quality**: solid-checker, atomic-functions-checker, security-auditor, security-first-checker, tdd-compliance-checker, module-boundary-checker, dependency-rule-checker

### Available Skills (slash commands)

- `/research "idea"` — Full research cascade → GO/PIVOT/KILL
- `/product` — PRD → API → Security → UX → Evals
- `/arch-review` — ADR + architecture analysis
- `/full-review` — All quality checkers → unified report
- `/quality-gate` — Quick check on changed files → GO/NO-GO
