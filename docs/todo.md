# To-do

The next pieces of work, in order. New requests go here first, in their place. Remove an item when it is done. Phases are in the [roadmap](roadmap.md).

## Now

0. **Ready for production** (asked 2026-12-30). Released as 1.0.0 on 2026-12-31 (tag `v1.0.0`). Published at https://github.com/Mithlesh04/kavach-rath, with a documentation site on GitHub Pages, https://mithlesh04.github.io/kavach-rath/ ([decision 0016](decisions/0016-documentation-site.md); asked 2026-12-30). Built: [guide chapter 11](guide/11-production.md), the template's audit test, the review's fixes and [decision 0015](decisions/0015-production-defaults.md)'s defaults, version 1.0.0 with a [changelog](../CHANGELOG.md), Apache-2.0 OR MIT. Left:
   - Usage cases for what is new: `App.attempt_limit`, `auth_session`'s `still_valid`, `Room.join`'s `key`, `realtime.address_of`, `ratelimit.network`, the caps on buckets and idempotency keys.
1. **New features for 1.1** (asked 2026-12-31), in this order:
   - Agent tools from routes over MCP: **built** ([decision 0017](decisions/0017-agent-tools-from-routes.md), [guide chapter 12](guide/12-agent-tools.md)). Usage cases written and run.
   - Webhooks both ways: **built** ([decision 0018](decisions/0018-webhooks-both-ways.md), [guide chapter 13](guide/13-webhooks.md)). Usage cases written and run. Left: refusing names that resolve to private addresses waits for Kavach (K51).
   - Passkeys: **built** ([decision 0019](decisions/0019-passkeys.md), [guide chapter 14](guide/14-passkeys.md)). Left: a trial with real browsers and devices. TOTP codes wait for HMAC-SHA-1 in Kavach (K52).
   - API versions and retirement: **built** (`app.deprecate`, [guide chapter 4](guide/04-api-docs.md#retire-a-route)).
   - Tenants: **built** ([decision 0020](decisions/0020-tenants.md), [guide chapter 5](guide/05-security.md#tenants)).
   - A TypeScript client made from a contract.
2. **Speed:** since Kavach 6bb6a86 Rath holds 5,000 requests/s with p50 0.7 ms; left is the tail, p99 24 ms where Go has 2.6 ms on the same machine ([benchmarks](../benchmarks/README.md#second-look-2026-11-14-the-same-laptop-busy-trends-only), K17, noted in Kavach's to-do). The native end-to-end run of every example passes: `scripts/check-examples.sh` with `KAVACH` set to a compiler built from one commit.
3. **Benchmarks on a quiet machine,** load generator on another host, all five servers, then Axum, ASP.NET Core and NestJS ([benchmarks/](../benchmarks/README.md)).
4. **Single sign-on with real providers:** `app.auth_oidc` is built and tested against a fake provider; try it against Google, Entra ID and Keycloak (needs accounts).
5. **A `rath` command** for `rath doctor` (its checks are done: [doctor](../packages/doctor/README.md)) and later `rath new`: needs a maintainer's choice of where commands live, a new top-level folder and so a decision record. Until then a three-line program runs the checks.
6. **Usage tests:** 3,930 cases and 38 matrices over 326 items are written in [tests/usage/](../tests/usage/README.md) ([decision 0014](decisions/0014-usage-test-corpus.md)); the Kavach session ran a sample of 200 on 2026-12-16, on a copy with two missing `use` lines added, and 194 passed. Left:
   - Run the six that failed again. All are fixed since by reading only, along with every other case making the same mistakes: `expect output` written as a block (21 cases), `if let` with a pattern that may not match (17 places), a panic expected from written values, which is a compile error (6 cases, 6 tables), and a missing `uses` expected to fail in a private function, or marked on the wrong line (12 cases).
   - On 2026-12-30, on Kavach 1.1.0, the 53 cases that use `rath.bearer` and the session, rate-limit and room cases ran; all pass but `rath/auth-error/misuse-invalid-without-reason`: Kavach accepts `fail AuthError.Invalid` without its `reason`, a Kavach fault fixed for 1.2 (error code `check`); the case is marked `Known-bug:` until then.
   - On 2026-12-20 Kavach 1.0.2 type-checked the cases about keys (139 files, one row of each table), since `std.crypto` now makes secret keys; two needed a fix. The other cases haven't been compiled on 1.0.2.
   - Run them all once a maintainer frees the machines, through Kavach's `kavach-usage-corpus` tool (K49, not yet on Kavach's `main`): about 5,116 runs with every table row and matrix combination, about 46 core-hours. A first full run will also find mistakes in the cases themselves, such as error codes the agents weren't sure of.
   - Answer each group README's **Open questions**: behaviour the code has but the docs don't state. Each answer goes into the package's README or the guide, then its case is written.

## Next

- Use std.http's new features where Rath has its own copy, once Kavach lands them (spec 14.11.3 to 14.11.11 since c83438e52; byte ranges, `if-match`, signed cookies, a cookie jar, progress and streamed responses are still being built, so Rath must not write its own). Compare and drop Rath's copy where std.http does the same job:
  - **url:** compare with `std.http.url`.
  - **cors:** compared 2026-12-16 with spec 14.11.8 and its code; Rath keeps its own. std.http has no subdomain patterns and lets a policy list `null`. From Kavach's batch 12, `null` or `*` with credentials is an error there too, and so is an origin no browser sends.
  - **client:** retries, timeouts, connection reuse.
  - **uploads:** compare with std.http's forms and multipart.
  - **realtime:** SSE and WebSocket controls.
  - **files:** ranges, ETag and 304, static folders.
  - **`rath.request`:** compare with `http.test_server` and `http.call`.

  Routing, middleware, sessions and rate limits stay in Rath. Rath's security rules (refused paths, the Origin rules, size caps) must hold in whatever it switches to. Each switch also changes its usage cases.

- Rooms across instances over Redis or NATS, for apps without PostgreSQL (done over PostgreSQL's LISTEN/NOTIFY in [examples/06-orders-pg](../examples/06-orders-pg/README.md)). Waits for a Redis or NATS client, a package in a repository of its own ([decision 0009](decisions/0009-general-libraries-in-their-own-repositories.md)): a maintainer starts that repository.

## Noted for later

- Route patterns: [decision 0004](decisions/0004-route-patterns-with-colon.md) chose `/orders/:id` because `{id}` needed escaping in a Kavach string. Since Kavach 9087137c quoted text is plain, so `"/orders/{id}"` would work too, though Kavach warns when `id` is a name in scope there. A maintainer decides whether to revisit it; until then `:id` stays.
- `example` clauses as OpenAPI examples: a handler takes a `Ctx`, so it rarely has one (handler summaries and descriptions from `///` comments are done).
- A route's success status for `POST` is `200` unless `status: 201` is given; revisit once real users say which default they want.
- Public routes ignore a sign-in token today: they always see an anonymous user. Optional sign-in on public routes (a personalised page) is proposed in [decision 0012](decisions/0012-optional-sign-in-on-public-routes.md), waiting for a maintainer.
- Bundling Swagger UI into the executable instead of loading it from a CDN, once Kavach can embed files ([decision 0005](decisions/0005-api-docs-from-types.md)).
- A per-request arena (Kavach spec 6.3) for handler work, measured before and after.
- Stopping a handler at the caller's deadline (`x-timeout-ms`): Kavach's `spawn … within d` (spec 9.6) can do it, and the 504 would come at the deadline instead of after the handler. Two costs to weigh first: a program that uses `within` anywhere gets cancel checks in its loops and calls, so every Rath app would pay them, and a handler stopped mid-write leaves only what `Drop` cleans up. Measure the cost, and a maintainer decides the default.
