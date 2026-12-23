# AGENTS.md — shared contract for all AI agents

Read by Claude Code (imported from `CLAUDE.md`) and GitHub Copilot CLI.
**Copilot Chat in IntelliJ does not read this file**: `.github/copilot-instructions.md` carries
the essentials for it. Change both when a shared rule changes.

## The talk

**Drop the beat: real-time GraphQL with Spring, WebSockets and microfrontends**
JFokus 2027, Stockholm · Tuesday 9 February 2027, 17:00–17:50, Room A1 (50 min)
Speakers: Frederieke Scheper (backend, `FS`) and Peter Eijgermans (frontend, `PE`)
Schedule: https://jfokus.se/schedule.html#Tuesday-9-February

### Abstract (as published, source of truth for the narrative)
> A good DJ doesn't play a fixed playlist. Instead, they read the room, cue the next track, and keep the dance floor on the same beat. Modern frontends need the same from their APIs.
>
> This session is a practical look at real-time Spring GraphQL, using a DJ Console to demonstrate queries, mutations, and subscriptions over WebSockets, with Project Reactor streaming changes to Angular microfrontends.
>
> The console brings that idea to life by reacting to its audience. Cheers, votes, energy drops, or even an empty dance floor can change what's playing. Queries preview the next track, mutations change the current one, and subscriptions keep every connected client in sync.
>
> Of course, the audience gets to influence the music. Scan a QR code, vote for the next track, and watch the console react in real time. And when it doesn't behave, we'll debug the flow to see where the beat gets lost.
>
> From warm-up to closing track, we'll build the pieces up and explore what happens when multiple clients can change and observe the same state. Expect real code, a live demo, and honest trade-offs about wh GraphQL subscriptions make real-time applications simpler. And where they don't.

## Who does what

| Area | Owner | May edit |
|---|---|---|
| `2027-02-jfokus-demo/` (Spring Boot API and Angular UI) | **Claude Code** | Claude only |
| `2027-02-jfokus-presentation/` (Reveal.js deck) | **GitHub Copilot** | Copilot; Claude only when the user asks |
| `AGENTS.md`, `.claude/`, `.github/` | user | when the user asks |

Slides may only state facts that match the code in `2027-02-jfokus-demo/`. The outline
`2027-02-jfokus-presentation/slides/00-outline.md` is the source of truth for slide order, titles and presenter (`PE` / `FS`).

## Working together through beads

Work is tracked in **beads** (`bd`, prefix `jfokus-202702-`); see the managed block below.

- **Labels**: `area:code`, `area:slides`, `area:tooling`.
- **Assignee = owner**: `claude` or `copilot`. Claude has `BEADS_ACTOR=claude`; Copilot passes `--actor copilot`.
- **Start of a session**: `bd ready --assignee <you>`, then claim before working.
- **Hand-offs**:
  - A slide needs a code change → bead `-l area:code -a claude`, added as a dependency of the slide bead
    (`bd dep add <slide-bead> <code-bead>`).
  - Code changed a fact on a slide → bead `-l area:slides -a copilot` with the exact correction.
- Close a bead with a reason that says what changed and where.

## Modules

- `2027-02-jfokus-demo/dj-console-api/`: Java 25, Spring Boot 4.2, Spring for GraphQL, PostgreSQL (JSONB). DDD, TDD mandatory.
- `2027-02-jfokus-demo/dj-console-ui/`: Angular 22 shell plus two Native Federation remotes. Consumes the API; never drives its design.
- `2027-02-jfokus-presentation/`: slides in `slides/act-NN-name/`, Mermaid sources in `diagrams/`, rendered to `diagram-assets/`
  (SHA-256 sidecars committed).

Commands: see `README.md`.

## Git workflow

- Work on `develop` in small commits; `main` only receives milestones.
- [Conventional Commits](https://www.conventionalcommits.org/), scopes `api`, `ui`, `slides`, `docs`, `tooling`.
  Reference the bead in the footer: `Refs: jfokus-202702-xyz`.
- Milestones are documented in `RELEASES.md`.

<!-- BEGIN BEADS INTEGRATION v:1 profile:minimal hash:cdcea925 -->
## Beads Issue Tracker

This project uses **bd (beads)** for issue tracking. Run `bd prime` to see full workflow context and commands.

### Quick Reference

```bash
bd ready              # Find available work
bd show <id>          # View issue details
bd update <id> --claim  # Claim work
bd close <id>         # Complete work
```

### Rules

- Use `bd` for ALL task tracking — do NOT use TodoWrite, TaskCreate, or markdown TODO lists
- Run `bd prime` for detailed command reference and session close protocol
- Use `bd remember` for durable project facts — not per-tool memory files, which fragment across accounts; keep per-operator preferences in your harness's own memory

**Architecture in one line:** issues live in a local Dolt DB; sync uses `refs/dolt/data` on your git remote; `.beads/issues.jsonl` is a passive export. See https://github.com/gastownhall/beads/blob/main/docs/core-concepts/sync-concepts.md for details and anti-patterns.

## Agent Context Profiles

The managed Beads block is task-tracking guidance, not permission to override repository, user, or orchestrator instructions.

- **Conservative (default)**: Use `bd` for task tracking. Do not run git commits, git pushes, or Dolt remote sync unless explicitly asked. At handoff, report changed files, validation, and suggested next commands.
- **Minimal**: Keep tool instruction files as pointers to `bd prime`; use the same conservative git policy unless active instructions say otherwise.
- **Team-maintainer**: Only when the repository explicitly opts in, agents may close beads, run quality gates, commit, and push as part of session close. A current "do not commit" or "do not push" instruction still wins.

## Session Completion

This protocol applies when ending a Beads implementation workflow. It is subordinate to explicit user, repository, and orchestrator instructions.

1. **File issues for remaining work** - Create beads for anything that needs follow-up
2. **Run quality gates** (if code changed) - Tests, linters, builds
3. **Update issue status** - Close finished work, update in-progress items
4. **Handle git/sync by active profile**:
   ```bash
   # Conservative/minimal/default: report status and proposed commands; wait for approval.
   git status

   # Team-maintainer opt-in only, unless current instructions forbid it:
   git pull --rebase
   git push
   git status
   ```
5. **Hand off** - Summarize changes, validation, issue status, and any blocked sync/commit/push step

**Critical rules:**
- Explicit user or orchestrator instructions override this Beads block.
- Do not commit or push without clear authority from the active profile or the current user request.
- If a required sync or push is blocked, stop and report the exact command and error.
<!-- END BEADS INTEGRATION -->
