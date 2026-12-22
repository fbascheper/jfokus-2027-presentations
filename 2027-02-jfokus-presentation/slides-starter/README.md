# Slides Starter — Drop the beat

Raw narrative input, **not** slide content. The other files here date from Spring I/O 2026.

## Abstract
> A good DJ doesn't play a fixed playlist. Instead, they read the room, cue the next track, and keep the dance floor on the same beat. Modern frontends need the same from their APIs.
>
> This session is a practical look at real-time Spring GraphQL, using a DJ Console to demonstrate queries, mutations, and subscriptions over WebSockets, with Project Reactor streaming changes to Angular microfrontends.
>
> The console brings that idea to life by reacting to its audience. Cheers, votes, energy drops, or even an empty dance floor can change what's playing. Queries preview the next track, mutations change the current one, and subscriptions keep every connected client in sync.
>
> Of course, the audience gets to influence the music. Scan a QR code, vote for the next track, and watch the console react in real time. And when it doesn't behave, we'll debug the flow to see where the beat gets lost.
>
> From warm-up to closing track, we'll build the pieces up and explore what happens when multiple clients can change and observe the same state. Expect real code, a live demo, and honest trade-offs about wh GraphQL subscriptions make real-time applications simpler. And where they don't.

## Gaps between the abstract and the current slides

The slides still tell the Spring I/O story, "From REST to GraphQL" (40 slides). The abstract promises:

- **Real-time as the main thread**: subscriptions currently get 2 slides in act 3 and 1 in act 6
- **WebSockets**: no slide on the graphql-ws handshake or connection lifecycle
- **Project Reactor**: `Flux` and `Sinks` appear in code only; multicast and backpressure are not explained
- **Shared state**: nothing on several clients changing the same session at once
- **Debugging live**: "see where the beat gets lost" has no slide or demo script
- **Trade-offs**: covered by "Subscriptions in Production"; could move earlier

Candidates to shorten: act 1 (REST vs GraphQL) and "Should I Migrate?" / "REST vs GraphQL" in act 6.
