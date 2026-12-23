# CLAUDE.md

@AGENTS.md

## Claude Code specifics

- Build and maintain the demo in `2027-02-jfokus-demo/` with TDD (see `.claude/rules/`).
- After a relevant code change, run the `presentation-reviewer` agent and file each incorrect slide
  as a bead for Copilot. Do **not** edit `2027-02-jfokus-presentation/` unless the user asks.
- `BEADS_ACTOR=claude` is set in `.claude/settings.json`; `bd prime` runs at session start.
- Use the `beads` skill (`.claude/skills/beads`, shared with Copilot via `.agents/skills/beads`).
- Keep `.beads/issues.jsonl` out of git: `export.auto` stays off.
- Never use the system Python; only a project venv.
