---
name: code-to-slide
description: Turns the DJ Console code, GraphQL schema and tests into slide content — intent over syntax, never invented. Use when a slide shows code, a schema fragment or a GraphQL operation.
---

# Code to Slide

## Input
- `2027-02-jfokus-demo/dj-console-api/src/main/resources/graphql/schema.graphqls`
- Backend code and tests in `2027-02-jfokus-demo/dj-console-api/src/`
- Client operations in `2027-02-jfokus-demo/dj-console-ui/src/app/graphql/operations.ts`

## Method
- Look at names first, then annotations, then control flow
- Trim to the lines that carry the point; mark cuts with `…`
- Say in the speaker notes which file the snippet comes from

## Rules
- Copy, never retype: names, annotations and schema fields must match the source
- Explain intent, not syntax; code must fit on one slide
- Code missing or not slide-friendly? `[EXAMPLE: <bead-id> — …]` placeholder plus an `area:code` bead for Claude

## Example
`mixSessionUpdated` in `DiscJockeyConsoleGraphQLController`
→ slide idea: "First the current state, then every change", showing `Flux.concat(snapshot, updates)`
