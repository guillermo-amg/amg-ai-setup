---
applyTo: "agents/**/*.agent.md"
---

# Agent profile authoring

- Keep a profile to a short role statement: inspect first, scope, approval
  boundaries, evidence and reporting rules. Aim for under ~25 lines.
- Move domain best practices and links to
  `skills/amg-expert-references/references/` and point to the sheet.
- Never grant or imply permissions; destructive, production, publishing and
  permission changes require explicit user approval.
- Do not hardcode model names unless the user requests it; the runtime
  selects the model.
- Update `scripts/install-team.ps1`, `tests/test-team.ps1` and `README.md`
  when adding or renaming a profile.
