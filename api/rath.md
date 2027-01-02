---
title: "rath"
nav_order: 0
parent: API
---

{% raw %}
# rath

The framework: apps, typed handlers, sign-in, API docs and the request pipeline. Needs `Net` to serve; users grant it with `can = ["Net"]`.

How to use it is in the [guide](../guide/); how it works is in [design/architecture.md](../design/architecture.html).

## Public API

| Name | What |
|---|---|
| `rath.app(state)`, `rath.new()` | A new app, with shared state or none (`NoState`) |
| `App.get / post / put / patch / delete(pattern, handler, access: Access.SignedIn, roles: [])` | A typed route; `post` also takes `status:`; with `roles`, the user needs one of them; with `callers`, only those services may call it |
| `App.serve(route, handler, access: Access.SignedIn, status: 200, roles: [], callers: [])` | A contract route (package `contract`), answered by `handler` |
| `App.with_route(entry)` | A route built by hand with `rath.typed.entry<P, R, E, S>(…)` |
| `App.webhook(pattern, check, handler)` | A public `POST` route for webhooks ([decision 0018](../decisions/0018-webhooks-both-ways.html)): `check(request) -> String ! WebhookError` (such as `webhook.verify`) proves the sender and gives the message id; `handler(request, id, ctx) -> Response`. Its requests aren't counted as attempts; a refused one is 401, and counted |
| `App.raw(method, pattern, handler, access: Access.SignedIn, roles: [], callers: [])` | A route over the raw request: files, uploads, WebSockets |
| `App.auth(check)` | Who a request is from: `fn(Request, S) -> User ! AuthError` |
| `App.auth_jwt(keys, issuer, audience)` | Sign-in with bearer JWTs (package `auth`): `sub` is the user, `roles` the roles |
| `App.auth_session(key, cookie: "__Host-sid", still_valid: none)` | Sign-in with a sealed session cookie; unsafe requests from other sites refused ([decision 0007](../decisions/0007-csrf-by-fetch-metadata.html)). `still_valid(user, made, state)` can end a session early: `false` is a 401 |
| `App.attempt_limit(limit, proxies: [])` | Attempts per client address: requests to public routes that change something, and failed sign-ins; 429 past `limit`. On by default, 30 a minute with bursts of 10 ([decision 0015](../decisions/0015-production-defaults.html)) |
| `App.auth_oidc(idp, client_id, client_secret, redirect, on_sign_in, after: "/", sign_in_path: "/auth/sign-in", seconds: 43_200)` | Single sign-on through an OpenID Connect provider ([decision 0011](../decisions/0011-single-sign-on-in-the-framework.html)): two routes, a sealed flow cookie, the ID token checked, `on_sign_in(claims, state) -> User ! AuthError` finds the app's user by `claims.iss` and `claims.sub` (`claims.email` is set only when the provider verified it), then the session cookie of `auth_session` (which comes first). The session lasts `seconds` (12 hours). `idp` is `sso.connect(issuer, time.now_ms())` at start, with `use rath.sso` |
| `App.trace(follow: Bool)` | Whether a request continues its caller's W3C trace, as services behind your gateway should, or starts a new one (the default, so a client can't choose its trace; decision 0015) |
| `App.deprecate(route, since_ms, sunset_ms: 0, link: "")` | Marks a route added before (`"GET /v1/orders/:id"`) as going: its answers carry `deprecation`, `sunset` and `link` (RFC 9745, RFC 8594), the API docs mark it `deprecated`, each call is logged as `RetiredCalled`. Call `docs` after it ([guide 4](../guide/04-api-docs.html#retire-a-route)) |
| `App.tenants(by, known: every name)` | Many tenants in one app ([decision 0020](../decisions/0020-tenants.html)): `by` is `Tenancy.Subdomain(base:)` or `Tenancy.Header(name:)`; 404 for none or one `known(name, state)` says doesn't exist; 403 for a signed-in user whose `User.tenant` is another; `ctx.tenant` in handlers; `rate_limit(by: throttle.By.Tenant)` for a limit each |
| `App.cors(policy)` | Cross-origin calls from browsers (package `cors`) |
| `App.docs(path, access: Access.SignedIn, title:, version:)` | Swagger UI at `path`, OpenAPI at `path/openapi.json` |
| `App.mcp(tools, path: "/mcp", name: "")` | The routes named in `tools` (`"GET /orders/:id"`) served as MCP tools for AI agents ([decision 0017](../decisions/0017-agent-tools-from-routes.html)): each call goes through the app as a request to its route, so its sign-in, roles and limits hold; `tools/list` shows each caller only the tools it may call |
| `App.limits(limits)` | Kavach `ServeLimits` for every client |
| `App.rate_limit(limit, by: throttle.By.User)` | A token bucket per signed-in user, per API key header (`By.Header(name:)`), or per client address (`By.Address(proxies: [...])`, believing `x-forwarded-for` only from the proxies listed): 429 with `retry-after`, `RateLimit` headers on every answer. IPv6 clients count by their /64. At most 100,000 buckets are kept, so a flood of new names can't fill memory |
| `App.idempotency(seconds: 86_400)` | A repeated `POST`/`PATCH` with the same `idempotency-key` gets the first answer (`idempotent-replayed: true`); the key with another body is 422, while the first still runs 409. At most 100,000 keys are kept: past that, expired ones make room, and with none expired a new key gets 503 with `retry-after` |
| `App.tls(cert, key, clients: "")` | Serve over TLS (PEM; `key` is a `secret` parameter), HTTP/2 or HTTP/1.1 as the client chooses; with `clients`, mutual TLS; turns on HSTS |
| `App.hsts(seconds)` | HSTS for apps behind a TLS-ending load balancer |
| `App.dev_errors(on: true)` | For development: a handler's server error (5xx) answered with its printed form as `detail`, and as a page to a browser; `ctx.dev_errors()` says whether it is on, and `audit` reports it |
| `App.compress(min_bytes: 1_024)` | Text answers of at least `min_bytes` sent in brotli, zstd or gzip, whichever the client wants most; streamed answers, and those whose handler set `cache-control: no-transform`, as they are |
| `App.ready() -> App<S> ! StartError` | Checks every rule and builds the routes; `run` calls it |
| `App.handle(request) -> Response` | The answer to one request (tests call it) |
| `App.audit() -> [Finding]` | Rath's security audit: the attacks a tester would try, through `handle`; assert it is empty in a test |
| `App.run(address) ! StartError uses Net` | Serves until stopped; finishes requests under way on a stop signal |
| `Ctx<S>` | `state`, `user`, `request_id`, `request`, `tenant` (its trace is Kavach's: `log.trace_id()`); `set_header(name, value)` adds a header to the answer; `time_left_ms()` is what is left of the caller's deadline (`x-timeout-ms`), to pass on; a request whose deadline has passed gets 504 |
| `Access` | Who may call a route: `SignedIn` (the default), `Public`, or `Optional` (anyone, with the user when one is signed in; [guide 5](../guide/05-security.html#pages-for-everyone-that-know-who-is-signed-in)) |
| `User` | `id`, `roles`, `via` (the calling service, with internal tokens), `tenant` (with `App.tenants`), `signed_in()`, `has(role)` |
| `Status` | The interface error types implement: `fn status(self) -> Int` |
| `ApiError` | Ready-made errors: `BadRequest`, `Unauthorized`, `Forbidden`, `NotFound`, `Conflict`, `Unavailable` |
| `NoInput`, `NoState` | For handlers with no input, apps with no state |
| `rath.context(state, user, request_id: "test-request")` | A context for calling a handler directly, in tests and jobs |
| `rath.request(method, path, body: "", token: "", headers: [])` | A request for testing a ready app with `app.handle`: `body` sent as JSON, `token` as a bearer token; what follows a `?` in `path` becomes its `query` |
| `rath.header_ok(name, value)` | Whether a handler may add the header: no line breaks (`set_header` `require`s it) |
| `rath.bearer(request) -> secret String?` | The token of `authorization: Bearer …`, as a secret |
| `rath.session_cookie(key, user, seconds)`, `rath.end_session_cookie()` | The `set-cookie` values that sign a user in and out |
| `rath.typed.entry<P, R, E, S>(…)` | A typed route built by hand; what `get` and the others call |

## Details

How Rath behaves where the guide doesn't go into it. Each point has a usage case in [tests/usage/rath/](https://github.com/Mithlesh04/kavach-rath/blob/main/tests/usage/rath/README.md).

**Routes and methods**
- `allow` on a 405 lists the path's methods in the order their routes were added. Methods match exactly: `get` is not `GET`, so it gets 405.
- `post(status:)` and `serve(status:)` take 200 to 299. With 204 the handler's result is not sent, and the answer has no `content-type`.
- A path is decoded once: `/files/%252e%252e` is the plain piece `%2e%2e`, never `..`. A piece with a control character (`%0D%0A`, `%09`, `%7F`) is 400.
- `auth` called twice: the last one counts. `tls` keeps a `max-age` an earlier `hsts` gave (two years otherwise); `hsts` after `tls` sets it.
- `Entry.documented` says whether a route is in the API docs; `raw` routes are not.

**Input**
- A field given in both the body and the query takes the body's value. A path piece must agree with the body (422 otherwise). A field given twice in the query is 400, as a proxy in front may read the other value; a list field takes every value.
- `content-type` is matched without regard to case; it must be `application/json` or `application/<name>+json`, with any `charset` UTF-8. A look-alike (`application/jsonx`), a list of types or UTF-16 is 415.
- A body with a key twice, or nested deeper than Kavach's JSON reader allows, is 400.

**Answers and headers**
- An error whose `status()` is outside 400 to 599 is answered 500.
- `ctx.set_header` sends a header set twice twice. Headers a handler set stay on its error answer, so a sign-out cookie still goes out. A name or value with a line break breaks its `require` (`header_ok`): written out, a compile error; from a request, a panic, which the server answers 500, never a forged header.
- Compression covers every `text/*` type, JSON, JavaScript, XML, NDJSON and `+json`/`+xml` types, but not `text/event-stream`.
- The `dev_errors` page keeps the problem's status.

**Sign-in, callers and keys**
- `rath.bearer` takes the scheme in any case (`bearer abc`) and trims spaces around the token.
- `callers:` names match exactly, case included, against the internal token's service and the client certificate.
- `rath.session_cookie` with a key that isn't 32 bytes fails with `CryptoError.BadKey`.
- An `idempotency-key` that isn't 1 to 255 visible ASCII characters is 400. Answers are kept up to 64 KiB each and 64 MiB in all; a repeat of one too large to keep, or streamed, is 409, and the handler doesn't run again.
- A CORS origin is matched without regard to case and echoed as the browser sent it.

**Test helpers and ids**
- `rath.context` gives the handler `GET /` with no headers.
- `rath.request` with a body adds `content-type: application/json`, unless `headers` has a `content-type` of its own.
- A request id the caller sends is kept when it is 8 to 64 ASCII letters, digits, `-` or `_`; otherwise Rath makes one. A negative `x-timeout-ms` counts as a deadline already passed. A request that matched no route is logged with the route `-`.

**Modules users may `use`**: `rath.typed`, `rath.sso`, `rath.input`, `rath.openapi`, `rath.devpage`, `rath.throttle` and `rath.tenants`, besides `rath` itself.

| File | What |
|---|---|
| [src/lib.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/rath/src/lib.kav) | The public types: `App`, `Ctx`, `User`, errors; helpers |
| [src/routes.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/rath/src/routes.kav), [src/routes.test.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/rath/src/routes.test.kav) | `App`'s route methods: `get`, `post`, …, `serve`, `raw`, `webhook`; webhooks from one sender, and forged ones, tested |
| [src/tenants.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/rath/src/tenants.kav), [src/tenants.test.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/rath/src/tenants.test.kav) | `App.tenants`: the tenant of a request, tenant-hopping refused, a limit per tenant |
| [src/mcp.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/rath/src/mcp.kav), [src/mcp.test.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/rath/src/mcp.test.kav) | `App.mcp`: routes as MCP tools for AI agents; an agent's session and the attacks it refuses tested |
| [src/setup.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/rath/src/setup.kav) | `App`'s setup: sign-in (`auth_oidc` too), CORS, docs, TLS, limits, tracing, compression |
| [src/pipeline.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/rath/src/pipeline.kav), [src/pipeline.test.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/rath/src/pipeline.test.kav) | `ready`, `handle`, `run` and `audit`: the request pipeline; deadlines, trace context, HEAD and compression tested |
| [src/signon.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/rath/src/signon.kav) | Single sign-on's two routes |
| [src/throttle.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/rath/src/throttle.kav), [src/throttle.test.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/rath/src/throttle.test.kav) | Rate limits, taken atomically across cores; per address behind trusted proxies |
| [src/idempotency.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/rath/src/idempotency.kav) | Idempotency keys, claimed atomically across cores |
| [src/typed.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/rath/src/typed.kav) | Typed handlers: input gathered and checked, result and error answered |
| [src/devpage.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/rath/src/devpage.kav) | The page `dev_errors` shows a browser |
| [src/signin.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/rath/src/signin.kav) | Bearer tokens, session cookies, the cross-site check |
| [src/logs.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/rath/src/logs.kav) | The log events: `RequestDone`, `HandlerFailed`, `SignInFailed`, `RetiredCalled` |
| [src/answers.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/rath/src/answers.kav) | Answers without a handler: preflights, 401, 405 |
| [src/audit.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/rath/src/audit.kav) | The security audit |
| [src/input.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/rath/src/input.kav) | Gathering input from path, query and body; refusing unknown fields |
| [src/compression.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/rath/src/compression.kav) | Compressed answers: the format a client wants, which answers to compress |
| [src/secure.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/rath/src/secure.kav) | Security headers, request ids, bearer tokens |
| [src/openapi.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/rath/src/openapi.kav) | The OpenAPI 3.1 document |
| [src/swagger.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/rath/src/swagger.kav) | The Swagger UI page, pinned with integrity hashes |
| [src/sso.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/rath/src/sso.kav), [src/sso.test.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/rath/src/sso.test.kav) | Single sign-on's calls to the provider: discovery, keys (cached), the code exchange; a whole sign-in tested against a fake provider |
| [src/lib.test.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/rath/src/lib.test.kav) | Stories of requests through an app |

{% endraw %}
