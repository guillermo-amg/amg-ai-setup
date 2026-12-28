# AMG AI setup

Personal GitHub Copilot CLI team for Power BI/Fabric, Databricks, MongoDB
Atlas, relational databases, code review and CI/CD. Agents are short role
profiles; deep, source-linked knowledge lives in on-demand reference sheets
so context stays small.

## Contents

| Path | Purpose |
|---|---|
| `agents\` | Nine profiles (see below) |
| `skills\amg-decision-debate` | Debate workflow (independent proposals, neutral judge, three voters) |
| `skills\amg-expert-references` | Per-topic reference sheets with official sources, loaded on demand |
| `skills\powerbi-semantic-model-development`, `skills\axpo-html-design` | Pre-existing skills, unchanged |
| `.github\copilot-instructions.md`, `.github\instructions\` | Repository instructions (apply in this folder only) |
| `scripts\install-team.ps1`, `tests\test-team.ps1` | Install into `~\.copilot` and validate |
| `examples\prompts.md`, `tests\scenarios.md` | Example prompts, manual behavior checks |

## Install

```powershell
.\tests\test-team.ps1                # validate sources
.\scripts\install-team.ps1           # copy agents + skills to ~\.copilot
.\scripts\install-team.ps1 -Update   # overwrite after reviewing local edits
.\tests\test-team.ps1 -Installed     # confirm personal copies match
```

The installer refuses to overwrite different files without `-Update`, and does
not install plugins, configure MCP, grant permissions or touch Git. It honors
`COPILOT_HOME`. Personal copies are not the source of truth; edit here, then
re-run. Never store secrets in this repository.

## Daily use

Start Copilot in the project you work on, then:

- `/agent` selects a specialist (or `copilot --agent amg-powerbi-expert`)
- `/skills` lists skills; `/env` shows loaded agents, skills and MCP
- `/model` picks a stronger model for design or deep reviews
- `/help` lists the commands your CLI version supports

| Task | Agent | Reference sheet |
|---|---|---|
| Explain/debug measures, build or review semantic model, TMDL, Power Query, report numbers | `amg-powerbi-expert` | `powerbi-fabric.md` |
| Pipelines, Delta, Unity Catalog, jobs, bundles, Spark/SQL tuning | `amg-databricks-engineer` | `databricks.md` |
| Schema design, indexes, aggregations, Atlas Search/Vector, ops | `amg-mongodb-expert` | `mongodb-atlas.md` |
| Query plans, migrations, locking, backup/restore, DB security | `amg-dba-expert` | `dba.md` |
| Workflow security, releases, deployment, bundle/PBIP pipelines | `amg-cicd-expert` | `cicd-github-actions.md` |
| Read-only diff review | `amg-code-reviewer` | `code-review.md` |
| Multi-domain feature or delivery | `amg-orchestrator` | per delegate |
| Contested design choice | `amg-decision-maker` (judge: `amg-debate-judge`) | per topic |

Sheets live in `skills\amg-expert-references\references\`. Agents load the
relevant one only when needed; you can also ask: "Load amg-expert-references
and use the Databricks sheet."

## Example workflows

1. **Slow Power BI report**: `amg-powerbi-expert` - "Using the open PBIP,
   find the slowest measures, propose DAX/model changes, cite sources, do not
   publish." Then `amg-code-reviewer` on the diff.
2. **Pipeline change**: `amg-databricks-engineer` - "Make this load
   incremental and idempotent; add local tests; run `bundle validate` only."
   Then `amg-cicd-expert` to review the deploy workflow.
3. **Atlas query performance**: `amg-mongodb-expert` - "From these explain
   outputs and schema, recommend indexes (ESR); do not connect to Atlas."
4. **Migration safety**: `amg-dba-expert` - "Assess lock risk and rollback
   for this migration; do not execute."
5. **Import vs Direct Lake vs DirectQuery**: `amg-decision-maker` with stated
   criteria and constraints.
6. **Cross-cutting feature**: `amg-orchestrator` with file ownership per
   specialist and an approval gate before any deployment.

More prompts: `examples\prompts.md`.

## Useful commands outside Copilot

```powershell
databricks bundle validate           # read-only check
databricks bundle deploy -t dev      # changes a workspace: ask first
actionlint                           # workflow lint (if installed)
git --no-pager diff --stat
```

Run deploys, production queries and Atlas/Fabric logins only with your
explicit approval.

## Maintaining the setup

- Add domain knowledge to a reference sheet (concise, `## Sources` section,
  official links, registered in the skill's `SKILL.md`), not to agent prompts.
- Keep agents short; see `.github\instructions\`.
- Re-verify version-sensitive facts (product renames, feature availability)
  against the linked sources periodically.
- Run `tests\test-team.ps1`; use `tests\scenarios.md` for behavior checks.

## Guardrails

Keep manual approvals and least-privilege credentials. Profiles are
instructions, not security controls; reviewers are told to be read-only, but
enforce access separately. Delegation, tool access and plugins depend on the
host and permissions. MongoDB Atlas MCP is disabled by default; enabling or
authenticating is your decision. The Power BI plugin, Fabric and Databricks
skills are reused if installed. The debate must report missing participants
and never fabricate votes.
