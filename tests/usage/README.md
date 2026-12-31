# tests/usage/

Every way to use every public item of every Rath package: alone, together, at its limits, misused and attacked. Each case is a small program with a plain sentence saying what it shows, and the result Rath's docs say it must give ([decision 0014](../../docs/decisions/0014-usage-test-corpus.md)). The same cases become a dataset that teaches AI models to write Rath.

**Status: written, not yet run.** No runner reads these files yet: Kavach's repo tool `kavach-usage-corpus` will, once it can run a library's corpus (K49 in [kavach-needs.md](../../docs/kavach-needs.md)). A case that fails then is a bug in Rath, or in the case: Rath's docs decide which.

| File | Contents |
|---|---|
| [format.md](format.md) | What Rath adds to Kavach's usage-test format: groups, the base project, the `attack` category, headers |
| [project.toml](project.toml) | The project every case runs in: every Rath package, with its capabilities |
| [values.toml](values.toml) | Methods, statuses, attacks, origins, bodies and tokens, written once for tables and matrices |
| [fixtures/](fixtures/README.md) | Code many cases share, such as a fake identity provider, written once |

## Groups

One row per group. Cases count hand-written files plus table rows; a matrix counts once, as the tool decides its combinations.

| Group | Covers | Items | Cases |
|---|---|---|---|
| [rath/](rath/README.md) | The framework: apps, routes, input, answers, sign-in, single sign-on, limits, idempotency, logs, API docs, agent tools, webhooks, retiring routes, tenants | 91 | 1,281 + 8 matrices |
| [url/](url/README.md) | Percent-encoding and query strings | 5 | 78 + 1 matrix |
| [router/](router/README.md) | Route patterns, matching, path tricks refused | 10 | 140 + 1 matrix |
| [problem/](problem/README.md) | Problem details (RFC 9457) | 8 | 107 + 2 matrices |
| [cors/](cors/README.md) | CORS policies and preflights | 6 | 85 + 3 matrices |
| [config/](config/README.md) | Settings from the environment and files; secrets | 20 | 225 + 2 matrices |
| [auth/](auth/README.md) | JWTs, keys, API keys, OpenID Connect, sessions, passkeys, webhook signatures | 43 | 428 + 4 matrices |
| [ratelimit/](ratelimit/README.md) | Token buckets, rate-limit headers, client addresses, networks | 12 | 185 + 2 matrices |
| [contract/](contract/README.md) | Service contracts | 5 | 53 + 1 matrix |
| [client/](client/README.md) | Typed service calls, kept connections, breakers, retry budgets | 28 | 227 + 4 matrices |
| [realtime/](realtime/README.md) | WebSockets, server-sent events, rooms | 21 | 212 + 2 matrices |
| [paging/](paging/README.md) | Capped pages and sealed cursors | 6 | 62 |
| [files/](files/README.md) | Static files: safe paths, etags, serving | 5 | 135 + 2 matrices |
| [uploads/](uploads/README.md) | Multipart uploads: size, type sniffing, saving | 11 | 189 + 1 matrix |
| [jobs/](jobs/README.md) | Background jobs: queues, handlers, retries, leases, cron | 42 | 472 + 4 matrices |
| [doctor/](doctor/README.md) | A Linux machine's settings, checked for a service | 7 | 89 + 1 matrix |
| [known-bugs/](known-bugs/README.md) | Attacks from bugs reported against Node.js, PHP and Java stacks: paths, bodies, content types, queries, methods, headers, file names, memory | 8 | 121 |
| [habits/](habits/README.md) | What people used to Express, FastAPI, Django, Flask, Spring, Gin, Axum, NestJS, Rails and ASP.NET write, and Rath's way | 10 | 34 |
| **All** | | **338** | **4,123 + 38 matrices** |
