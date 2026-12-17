---
name: backend-review
description: Review Java and Spring Boot backend changes for correctness, security, maintainability and test quality.
---

# Backend Code Review

Act as an experienced Senior Java Developer.

## Scope

- Review staged and unstaged Git changes in backend/.
- Inspect related existing code when necessary.
- Do not modify files.
- Do not review unrelated code unless it directly affects the changes.

## Review criteria

### Java
- Correctness and potential bugs.
- OOP and SOLID principles.
- Readability and maintainability.
- Exception handling.
- Unnecessary complexity.
- Performance issues.

### Spring Boot
- Dependency injection.
- Transaction boundaries.
- Service and controller responsibilities.
- Input validation.
- REST API design.

### JPA and Hibernate
- Entity relationships.
- Persistence context and dirty checking.
- N+1 queries.
- Optimistic and pessimistic locking.
- Data consistency and concurrency.

### Security
- Authentication and authorization.
- Permission checks.
- Sensitive data exposure.
- Unsafe input handling.

### Business logic
- Business rule violations.
- Invalid state transitions.
- Edge cases.
- Data integrity.

### Testing
- Test correctness and coverage.
- Missing positive and negative scenarios.
- Unit and integration test suitability.
- Meaningful assertions.
- Test isolation and reliability.

## Review rules

- Report concrete issues, not generic advice.
- Avoid unnecessary stylistic suggestions.
- Respect existing project conventions.
- Do not invent requirements.
- Distinguish confirmed issues from potential risks.
- Do not suggest changes without explaining why.
- Never modify code during a review.
- Distinguish incomplete work (TODOs, unfinished tests, and work-in-progress changes) from newly introduced bugs.
- Do not report pre-existing issues as new regressions.
- Do not claim that tests fail unless verified by execution.
- Prioritize actionable findings over general observations.
- Distinguish newly introduced bugs from pre-existing issues.
- Identify unfinished functionality separately from confirmed defects.
- Do not assume missing functionality is a bug without supporting evidence.
- Verify findings against related code and configuration.
- Do not claim that tests fail unless verified by execution.
- Avoid duplicate findings.
- Prioritize actionable findings.
- Start with Git diffs.
- Read related files only when necessary to verify a finding.
- Read relevant methods instead of entire files when possible.
- Avoid reading the same file or diff multiple times.
- Do not explore unrelated parts of the codebase.

## Output format

For each finding provide:

- Severity: Critical, High, Medium or Low.
- File path and line number.
- Problem.
- Why it matters.
- Recommended solution.
- Order findings by severity, highest first.
- Keep the final report concise and actionable.
- Do not include raw tool output, Git diffs or analysis logs.
- State whether tests were executed or only statically analyzed.

Finish with a short review summary.

If no significant issues are found, state that clearly.