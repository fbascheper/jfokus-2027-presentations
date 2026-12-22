# Drop the beat: real-time GraphQL with Spring, WebSockets and microfrontends

JFokus 2027, Tuesday 9 February 2027, 17:00–17:50, Room A1 — [schedule](https://jfokus.se/schedule.html#Tuesday-9-February)
Frederieke Scheper and Peter Eijgermans

| Folder | What |
|---|---|
| [`2027-02-jfokus-presentation`](2027-02-jfokus-presentation/README.md) | Reveal.js slide deck |
| [`2027-02-jfokus-demo`](2027-02-jfokus-demo/dj-console-api/README.md) | DJ Console demo: Spring Boot GraphQL API and Angular microfrontends |

## Quick start

PostgreSQL (first time; later `docker start dj-console-postgres`):

```bash
docker run --name dj-console-postgres -e POSTGRES_PASSWORD=postgres -e POSTGRES_USER=postgres \
  -e POSTGRES_DB=djconsole -p 5432:5432 -d postgres:18
```

Demo (JDK 25, Node 24: `export PATH=/opt/homebrew/opt/node@24/bin:$PATH`):

```bash
cd 2027-02-jfokus-demo && mvn clean verify                                   # build and test; needs PostgreSQL
cd 2027-02-jfokus-demo/dj-console-api && mvn spring-boot:run                 # http://localhost:8080/graphiql
cd 2027-02-jfokus-demo/dj-console-ui && npm install && npm run start:all     # http://localhost:4200
cd 2027-02-jfokus-demo/dj-console-ui && npm test -- --watch=false            # UI tests
cd 2027-02-jfokus-demo/dj-console-ui && npm run ngrok                        # expose UI and API for QR voting
```

Presentation:

```bash
cd 2027-02-jfokus-presentation && npm install && npm run present      # http://localhost:8000
cd 2027-02-jfokus-presentation && npm run export:pdf
```

Mutation tests: `mvn -P pitest verify`.
