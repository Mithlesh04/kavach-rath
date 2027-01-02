---
title: "Roadmap"
nav_order: 10
---

{% raw %}
# Roadmap

Each phase ends with an **exit test**. We move on when it passes. The order of work inside a phase is in [todo.md](https://github.com/Mithlesh04/kavach-rath/blob/main/docs/todo.md).

## Phase 1: Hello API (now)

- Routing with typed handlers, input from path, query and body, checked by the types and invariants. **Done.**
- Problem-details errors (RFC 9457), error types with exhaustive statuses. **Done.**
- Sign-in by default, strict CORS, security headers, request ids. **Done.**
- OpenAPI 3.1 from the types, Swagger UI at `/docs`. **Done.**
- Handler tests without a server (`rath.context`). **Done.**
- Every example built and run as a native executable against real HTTP clients. **Done** (`scripts/check-examples.*`: HTTP, HTTP/2 between services, WebSocket, events).
- First benchmarks: plain text and JSON against Fastify, NestJS, FastAPI, Gin, Axum and ASP.NET Core. *A first laptop look shows Kavach's server is the ceiling ([benchmarks](https://github.com/Mithlesh04/kavach-rath/blob/main/benchmarks/README.md)); waiting on Kavach (K17).*

**Exit test:** a CRUD service with sign-in, built natively, whose every route is checked by generated tests with no hand-written validation, and whose benchmark numbers are published.

## Phase 2: Real services

- `config`: typed settings from the environment, checked at start. **Done.**
- `auth`: signed tokens (JWT with Ed25519, ES256 or HS256) with `app.auth_jwt`, sealed session cookies, API keys; passwords with Argon2id from `std.crypto`. **Done**, with sessions (`app.auth_session`, CSRF protection by Fetch Metadata) and roles on routes.
- Rate limits (per IP, user or key), with `RateLimit` headers. **Done** (`app.rate_limit`: per user, per key, per client address behind trusted proxies).
- PostgreSQL through `kavach-postgres` (its own repository, [decision 0009](decisions/0009-general-libraries-in-their-own-repositories.html)): typed rows, a pool, transactions, queries checked before they run. **Done there, tested live**, with migrations at start (`pool.migrate`) and readiness (`pool.ping`), shown in [guide chapter 9](guide/09-settings-and-data.html). SQLite through `kavach-sql`'s `sqlite`, shown in [examples/07-notes-sqlite](examples/07-notes-sqlite.html) and checked end to end.
- Request logs and metrics through `std.log` (OpenTelemetry). **Done:** a `RequestDone` event and a span per request, and `http.server.request.duration` ([guide chapter 9](guide/09-settings-and-data.html#logs-traces-and-metrics)).
- Static files and uploads (raw routes over Kavach's streamed bodies). **Done** (`files`, `uploads`).
- Paged lists with capped sizes and sealed cursors (`paging`). **Done.**
- `sh scripts/new-service.sh` from a tested template ([decision 0010](decisions/0010-a-starter-template.html)). **Done.**

**Exit test:** a service with a database, sign-in and rate limits runs in production for a month without a security finding.

## Phase 3: Real time and many services

- WebSockets and server-sent events with messages typed as unions, origin-checked. **Done** (`realtime`), with rooms for event streams and WebSocket members (`room.talk`).
- Typed service clients made from the same route definitions as the server. **Done** (`contract`, `client`), with kept HTTP/2 connections whose calls run at once (`client.links`).
- Service-to-service security: mutual TLS, signed internal tokens, caller allow-lists checked against client certificates ([design/services.md](design/services.html)). **Done.**
- Deadlines passed along calls; retries with backoff and idempotency keys; circuit breakers. **Done** (`client`, `app.idempotency()`).
- Background jobs and the outbox pattern. **Done** (`jobs`, [decision 0013](decisions/0013-background-jobs-on-a-queue-interface.html)): Kavach's durable journal is for agents only, so jobs wait in the app's database, added in the same transaction as the change they are about ([examples/06-orders-pg](examples/06-orders-pg.html)).
- Trace context (W3C `traceparent`) through every call. **Done**, by Kavach itself since 1ac7966: `http.serve` continues it, calls send it, and spans go to a tracing system.

**Exit test:** three services and a gateway, talking only over mutual TLS, survive killing any one of them under load with no lost or doubled orders. **Passed** on one machine as [examples/08-orders-mesh](examples/08-orders-mesh.html), checked by both end-to-end scripts: each process killed at once (as in a crash) under load, 0 orders lost or doubled in 3 runs of each script (2026-11-17, Kavach 481c5ef9).

## Phase 4: Scale and the fast lane

- Rooms across instances (Redis, NATS); message queues (NATS JetStream, Kafka).
- The fast lane for latency-sensitive systems: binary protocols, UDP multicast feeds, pinned busy-polling cores, rings between cores, latency histograms ([design/performance.md](design/performance.html#the-fast-lane)).
- `rath doctor`: checks a machine's settings for low latency and says what to change. **The checks are done** ([doctor](api/doctor.html): open files, backlogs, ports, clock, CPU security fixes; with `latency: true` governor, isolated cores, busy polling, swappiness, huge pages); the `rath` command that runs them waits for a maintainer's choice of where commands live.
- `rath new` and generators for features.

**Exit test:** at least three outside teams run Rath services in production.

{% endraw %}
