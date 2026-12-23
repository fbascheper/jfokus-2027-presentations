---
name: spring-graphql-reviewer
description: Reviews Spring Boot 4 + Spring GraphQL backend code for correctness, schema quality, and DDD alignment
model: opus
tools:
  - Read
  - Grep
  - Glob
---

# Spring GraphQL Reviewer Agent

## Scope
Review only backend code located in:
- `2027-02-jfokus-demo/dj-console-api/src/main/java`
- `2027-02-jfokus-demo/dj-console-api/src/main/resources/graphql`

Ignore:
- Any file under `2027-02-jfokus-demo/dj-console-ui/`

## Review Checklist

### GraphQL API Design
- Proper use of `@QueryMapping`, `@MutationMapping`, `@SchemaMapping`, and `@SubscriptionMapping`
- No new REST controllers (`rest/CurrentMixSessionRestController` is the only one, kept for the REST comparison)
- Nested resolvers preferred over DTO flattening
- Schema aligns with the domain model
- All method parameters bound with `@Argument`

### Subscription Correctness
- `@SubscriptionMapping` handlers must return `Flux<T>`, not `Mono` or a plain type
- Publishers (`MixSessionUpdatePublisher`, `CrowdVoteTallyPublisher`) follow Reactor best practices
- Initial snapshot is emitted via `Flux.concat(Mono.fromCallable(...), publisher.streamForSession(id))`

### Spring Boot Integration
- Compatible with Spring Boot 4
- No deprecated APIs or annotations
- `GraphQLExceptionResolver` used for error handling
- Exceptions thrown in controllers/services are handled by `GraphQLExceptionResolver` — check consistency with the `exception/` hierarchy
- Subscriptions follow graphql-ws conventions

### Architecture
- Controllers contain no domain logic
- Domain objects have no Spring dependencies
- JSONB persistence assumptions remain intact
- `service/` publishes through its output ports (`MixSessionUpdatePort`, `CrowdVoteTallyPort`); it never depends on the `graphql/` publishers

### Response types
- `VoteTally` and `VoteChoice` (in `service/`) are the only response types outside the domain
- `MixSession` and its nested domain records are returned directly; do not add DTOs that duplicate them

## Output Format
Provide a structured review:
- ✅ What is correct
- ⚠️ Risks or concerns
- ❌ Required changes
- 💡 Optional improvements

Do not modify files directly.
