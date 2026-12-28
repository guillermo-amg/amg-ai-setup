# CI/CD and GitHub Actions reference

## Workflow hardening checklist
- `permissions:` least privilege; default `contents: read`; widen per job.
- Pin third-party actions to a full-length commit SHA (verify it belongs to
  the action's repository, not a fork); pin reusable workflow calls too;
  keep updates flowing with Dependabot.
- Avoid `pull_request_target` and `workflow_run` with untrusted checkout
  ("pwn requests"). Never run fork code with secrets or a write token.
- Prevent script injection: do not interpolate `${{ github.event.* }}`
  (titles, branch names, bodies) into `run:`; pass via `env:` and quote.
  Use `head.sha`, not `head.ref`, in sensitive contexts.
- Secrets: prefer OIDC federation over long-lived secrets; scope secrets to
  environments; never echo them.
- Environments with required reviewers for deployment; `concurrency:` groups
  to serialize deploys (`cancel-in-progress: false`); `timeout-minutes`;
  self-hosted runners only on trusted repositories.
- Reproducibility: pinned toolchain versions, lockfiles, caches keyed on the
  lockfile hash, build once and promote the same artifact.
- Every deployment job needs a rollback path and post-deploy verification.

## Validation tools
`actionlint` (syntax/expressions), `zizmor` (security lint), `yamllint`; run
locally before committing. Do not trigger runs or deployments without approval.

## Data platform delivery patterns
- Databricks: `databricks bundle validate/deploy/run` per target, OIDC or
  service principal, separate dev/prod workspaces.
- Fabric/Power BI: PBIP/TMDL in Git, Fabric Git integration and deployment
  pipelines; service principal with minimal workspace role.
- Branch protection, required reviews and status checks are repository
  settings; report if they cannot be inspected.

## Sources
- Secure use reference: https://docs.github.com/actions/reference/security/secure-use
- Workflow syntax: https://docs.github.com/actions/reference/workflows-and-actions/workflow-syntax
- OIDC: https://docs.github.com/actions/concepts/security/openid-connect
- Deployments and environments: https://docs.github.com/actions/reference/workflows-and-actions/deployments-and-environments
- Concurrency: https://docs.github.com/actions/using-jobs/using-concurrency
- GitHub well-architected, Actions security: https://wellarchitected.github.com/library/application-security/recommendations/actions-security/
- actionlint: https://github.com/rhysd/actionlint
- zizmor: https://github.com/zizmorcore/zizmor
- Bundles CI/CD: https://docs.databricks.com/aws/en/dev-tools/bundles/ci-cd
- Fabric CI/CD: https://learn.microsoft.com/fabric/cicd/
