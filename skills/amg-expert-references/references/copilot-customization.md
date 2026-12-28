# Copilot CLI customization reference

- **Custom agents**: `*.agent.md` (or `.md`) in `~/.copilot/agents` (personal)
  or `.github/agents` (repository). Frontmatter needs `description`; optional
  `name`, `model`, `tools`, `strict-tools-list`, `include-custom-instructions`.
  Personal agents win over repository ones with the same ID. Select with
  `/agent` or `copilot --agent <id>`.
- **Skills**: a folder with `SKILL.md` (`name`, `description` required;
  `license`, `allowed-tools` optional) plus supporting files referenced from
  it. Locations: `.github/skills`, `.claude/skills`, `.agents/skills`
  (project); `~/.copilot/skills`, `~/.agents/skills` (personal). The body is
  injected only when the skill is chosen, so keep bulk material in referenced
  files. `/skills` lists skills; `/skills add <dir>` adds a location.
- **Instructions**: `.github/copilot-instructions.md` (repository-wide),
  `.github/instructions/*.instructions.md` with `applyTo` globs
  (path-specific), and `AGENTS.md`. Keep them short and actionable.
- **MCP servers**: configured per user or repository; they need approval and
  authentication; instructions cannot grant access.
- Instructions are guidance, not a security boundary.

## Sources
- Custom agents (CLI): https://docs.github.com/en/copilot/how-tos/copilot-cli/customize-copilot/create-custom-agents-for-cli
- Skills (CLI): https://docs.github.com/en/copilot/how-tos/copilot-cli/customize-copilot/add-skills
- Repository instructions: https://docs.github.com/en/copilot/how-tos/configure-custom-instructions/add-repository-instructions
- Agent Skills spec: https://agentskills.io/
