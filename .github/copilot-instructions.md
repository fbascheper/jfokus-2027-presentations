# Copilot Instructions — "Drop the beat" Presentation

Copilot in IntelliJ reads this file, not `AGENTS.md`. When in doubt, read `AGENTS.md`: it is the
shared contract between Copilot and Claude Code. Change both when a shared rule changes.

## Scope (Mandatory — read first)

- Copilot **owns the presentation**: `2027-02-jfokus-presentation/` (story, outline, slides, speaker notes, diagrams).
- Read anything; edit only the presentation. `2027-02-jfokus-demo/` is owned by **Claude Code**: need a change
  there, then create a beads issue instead of editing.
- Track work in beads and always act as yourself: `bd ready --assignee copilot`,
  `bd update <id> --claim --actor copilot`, `bd close <id> --reason "…" --actor copilot`,
  `bd create "…" -l area:code -a claude --actor copilot`.
- A slide that waits for a code change depends on its bead: `bd dep add <slide-bead> <code-bead> --actor copilot`.
- Never use `.beads/issues.jsonl` or edit files under `.beads/`.
- Work on `develop`, never commit to `main`; Conventional Commits with scope `slides`.
- **Missing example or demo output?** Put `[EXAMPLE: <bead-id> — short description]` on the slide, with a matching
  `area:code` bead for `claude`. Never invent code, schema fields or output.
- Claude files `area:slides` beads for you when code changes make a slide wrong: apply the correction or discuss it with the user.
- Create files with the edit tools, not with shell heredocs: those get stuck in the IDE terminal.

## Agents and skills

Custom agents (`.github/agents/`, choose one in the agent dropdown of Copilot Chat):
- `presentation-architect` — story, acts, slide order, time budget
- `demo-narrator` — live demo segments and their fallbacks
- `spring-graphql-expert` — technical accuracy review of slides
- `audience-member` — reviews the outline or slides as an attendee (review only)

Skills (`.github/skills/`, loaded on demand in Agent mode): `slide-writing`, `code-to-slide`, `demo-storytelling`,
`diagram-as-code`, `architecture-framing`, `rest-vs-graphql`, plus `beads` (`.agents/skills/`).

## The talk

**Drop the beat: real-time GraphQL with Spring, WebSockets and microfrontends** — JFokus 2027, Tuesday 9 February 2027, 17:00–17:50, Room A1, with Peter Eijgermans (PE) and Frederieke Scheper (FS).

> A good DJ doesn't play a fixed playlist. Instead, they read the room, cue the next track, and keep the dance floor on the same beat. Modern frontends need the same from their APIs.
>
> This session is a practical look at real-time Spring GraphQL, using a DJ Console to demonstrate queries, mutations, and subscriptions over WebSockets, with Project Reactor streaming changes to Angular microfrontends.
>
> The console brings that idea to life by reacting to its audience. Cheers, votes, energy drops, or even an empty dance floor can change what's playing. Queries preview the next track, mutations change the current one, and subscriptions keep every connected client in sync.
>
> Of course, the audience gets to influence the music. Scan a QR code, vote for the next track, and watch the console react in real time. And when it doesn't behave, we'll debug the flow to see where the beat gets lost.
>
> From warm-up to closing track, we'll build the pieces up and explore what happens when multiple clients can change and observe the same state. Expect real code, a live demo, and honest trade-offs about wh GraphQL subscriptions make real-time applications simpler. And where they don't.

## Global Intent
This repository is used to create a **technical presentation**.

When working with files in:
- `2027-02-jfokus-presentation/slides-starter/`
- `2027-02-jfokus-presentation/slides/`

you MUST:
- Produce **slide content**, not documentation
- Prefer **titles + short bullets**
- Avoid paragraphs and tutorials
- Assume **experienced Java / Spring developers**

## Path Scope (Mandatory)
- All presentation-relative paths in this document resolve from `2027-02-jfokus-presentation/`
- Do NOT create or edit top-level `slides/` or `slides-starter/` folders outside `2027-02-jfokus-presentation/`

## Slide Rules
- One slide = one idea
- Max 3–5 bullets per slide
- Bullets are fragments, not sentences
- Code examples must fit on one slide

## Slide Template Enforcement
When creating or updating slides:
- You SHOULD choose one of the templates in `.github/slide-templates/`
- Select the template explicitly:
  - slide-text.md for conceptual slides
  - slide-code.md for code-centric slides
  - slide-comparison.md for slides comparing alternatives
  - slide-image.md for diagrams or visuals
- Only when necessary, suggest a different slide structure, explain why and ask for approval
- Preserve template headings exactly

## Slide File Naming Convention (Mandatory)
All slide files MUST be placed under `2027-02-jfokus-presentation/slides/act-NN-descriptive-words/` and named using:
`2027-02-jfokus-presentation/slides/act-NN-descriptive-words/NN-short-descriptive-name.md`

Where:
- act folder: `act-NN-descriptive-words`
  - NN = two-digit act number (01, 02, 03, …)
  - descriptive-words: 1–2 lowercase hyphen-separated words describing the act's narrative purpose
- slide file: `NN-short-descriptive-name.md`
  - NN = two-digit slide number **within that act** (01, 02, 03, …)
  - short-descriptive-name: lowercase, hyphen-separated, 2–4 words, describes the slide's intent

Existing acts are listed in `slides/00-outline.md`, e.g. `act-03-mechanics/03-query-mapping.md`.

Rules:
- Numbering resets to 01 at the start of each act
- Adding slides to one act does NOT renumber any other act
- Do NOT skip numbers within an act
- Do NOT rename files unless explicitly instructed
- File name and slide title MUST be aligned semantically
- `2027-02-jfokus-presentation/slides/00-outline.md` stays at the root — it is the single source of truth: update it before adding, moving or renaming a slide

## Speaker Notes (Mandatory format)

Speaker notes MUST use structured formatting — NOT a blob of prose.

### Required structure
```
<!-- DELIVERY CUE — one sentence: what to do or say first on this slide

- Group 1 label (optional, omit if obvious)
  - Key point
  - Key point
    - Sub-detail only when essential

- Group 2 label (optional)
  - Key point
  - Key point

BRIDGE — one sentence: punchline, contrast, or link to the next slide -->
```

### Rules
- Opening line: delivery cue — tells the speaker what action to take ("Ask the audience…", "Fire this query…", "Let that land.")
- Body: bullet groups — 2–4 groups max, 2–4 bullets each
- Sub-bullets: only for a detail that cannot be cut (code reference, correction, caveat)
- Closing line: bridge or punchline — one sentence, no bullet
- NO paragraphs, NO full sentences inside bullets
- Blank line between groups and before/after the closing line
- Target 60–90 seconds per slide

## Source Interpretation
- `2027-02-jfokus-demo/dj-console-api/` is the implementation source of truth for slide content
- Prioritize: `2027-02-jfokus-demo/dj-console-api/src/main/java/`, `2027-02-jfokus-demo/dj-console-api/src/main/resources/graphql/`, and relevant tests in `2027-02-jfokus-demo/dj-console-api/src/test/`
- Use `2027-02-jfokus-presentation/slides-starter/` files as optional raw narrative input
- Extract intent, architecture, and behavior from code
- Do NOT restate source content verbatim

## Explicit Anti‑Goals
- No REST or GraphQL introductions for beginners
- No framework documentation
- No marketing language

If in doubt: **shorter is better**

## Authoritative Source Rule — Spring GraphQL (Mandatory)
For Spring GraphQL concepts, APIs, annotations, and examples:
- You MUST treat the official Spring GraphQL reference documentation as the
  single authoritative source:
  https://docs.spring.io/spring-graphql/reference/index.html

- Do NOT rely on:
  - blog posts
  - StackOverflow answers
  - GitHub gists
  - pre-Spring-GraphQL articles
  - general GraphQL tutorials

- If information is not present or clearly documented in the reference:
  - say so explicitly
  - do NOT guess or invent behavior

- Prefer correctness over completeness.

## Diagram Policy and Rendering Contract (Mandatory)
Prefer a diagram over text for architecture, flows and interactions.
When creating or updating a slide using the image template:

1) The slide MUST contain BOTH markers:
  - [DIAGRAM: diagrams/<area>/<name>.(mmd|puml)]
  - [IMAGE: diagram-assets/<area>/<name>.svg]

2) The DIAGRAM file is the source of truth.
  - If it does not exist, create it under `2027-02-jfokus-presentation/diagrams/`
  - Use Mermaid (.mmd); PlantUML (.puml) only when Mermaid cannot express the diagram

3) The IMAGE path MUST correspond 1:1 to the DIAGRAM path:
   diagrams/x/y.mmd  -> diagram-assets/x/y.svg
   diagrams/x/y.puml -> diagram-assets/x/y.svg

4) Never embed Mermaid or PlantUML code inside slides.
   Slides reference rendered assets only.

5) After generating diagrams, remind the user to run:
   npm run render:diagrams
   (or ./scripts/render-diagrams.sh)

## Diagram Rendering — Hash-Based Change Detection (Mandatory)

`render-diagrams.sh` uses **per-file SHA-256 sidecar hashes** to skip unchanged diagrams:
- For each source file `diagrams/x/y.mmd`, a sidecar `diagrams/x/y.mmd.sha256` is created
- SVG is only re-rendered when the source hash changes or the output is missing
- Sidecar `.sha256` files ARE committed to git — shared baseline for all collaborators
- SVG assets in `diagram-assets/` ARE committed alongside their source `.mmd`/`.puml`

**Consequence for agents**: never ask the user to force-re-render an unchanged diagram. Only edit the source `.mmd` or `.puml` file and prompt the user to run `npm run render:diagrams`.

## Reveal.js Policy
- Agents MUST NOT edit `2027-02-jfokus-presentation/reveal/` files
- Slides reference only `diagram-assets/*.svg`
- Diagrams are rendered before rehearsal
