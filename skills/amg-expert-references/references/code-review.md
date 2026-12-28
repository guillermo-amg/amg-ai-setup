# Code review reference

## Method
1. Establish intent (PR description, issue) and the exact diff scope.
2. Read changed code plus callers, tests and contracts it touches.
3. Verify by evidence: run focused tests/linters when allowed; otherwise
   label findings as unverified.
4. Report only high-signal issues: correctness, regressions, data loss,
   concurrency, security, error handling, missing tests, breaking changes.
   Skip style unless it violates documented project rules.

## Finding format
Severity (critical/high/medium/low), file and lines, evidence, impact,
specific fix. Merge duplicates; never state speculation as fact. If none:
say so and list residual risks and what was not checked.

## Quick checks by area
- SQL/data: reversible migrations, locking, idempotency, nulls, time zones.
- Spark/Databricks: non-idempotent writes, `overwrite` scope, schema drift,
  hardcoded workspace/catalog names, secrets in code.
- DAX/TMDL: filter context, relationship/RLS changes, renamed measures that
  break reports.
- MongoDB: unindexed queries, unbounded arrays, write concern, operator
  injection from unsanitized user input (`$where`, `$ne`).
- Workflows: see `cicd-github-actions.md`.
- Security: injection, authorization gaps, secrets, unsafe deserialization,
  dependency risk. For explicit security reviews use the host's process.

## Sources
- Google engineering practices, code review: https://google.github.io/eng-practices/review/
- GitHub Copilot code review: https://docs.github.com/copilot/concepts/code-review/code-review
- OWASP Top 10: https://owasp.org/www-project-top-ten/
- OWASP Code Review Guide: https://owasp.org/www-project-code-review-guide/
