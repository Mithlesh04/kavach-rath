# rath

Usage cases for the framework package `rath` ([README](../../../packages/rath/README.md)): building an app, routes for every method, typed handlers and their input, answers and errors, state and context, `ready`, `handle` and `run`, the test helpers, settings and the dev page. Format: [format.md](../format.md), on top of [Kavach's](https://github.com/Mithlesh04/kavach/blob/main/tests/usage/format.md). Every request goes through `app.handle`, so no case needs the network, except `run`'s and single sign-on's (`Needs: net`).

Cases counts hand-written files plus table rows; a matrix counts once, as the tool decides its combinations. `layout` cases come from the tool.

## Items from lib, routes, pipeline, typed, input, answers, setup and devpage

`answers.kav` has no `pub(out)` items: its 401, 405 and preflight answers are covered through [app-handle](app-handle/README.md).

| Item | Kind | Cases | About |
|---|---|---|---|
| [app/](app/README.md) | function | 18 | `rath.app(state)`: an app whose handlers reach `state`; types of state, a `Shared` counter |
| [new/](new/README.md) | function | 5 | `rath.new()`: an app with no state |
| [app-type/](app-type/README.md) | type | 11 | `rath.App`: its forms, copies, and a whole shop with sign-in, roles, a rate limit and CORS |
| [app-get/](app-get/README.md) | method | 53 | GET routes: input from path and query, roles, path tricks refused, bad pieces 422 |
| [app-post/](app-post/README.md) | method | 31 + 1 matrix | POST routes: JSON body, `status:`, bad bodies 400/415/422, mass assignment refused |
| [app-put/](app-put/README.md) | method | 16 | PUT routes: id from the path, a body contradicting the path refused |
| [app-patch/](app-patch/README.md) | method | 19 | PATCH with optional fields, unknown fields refused |
| [app-delete/](app-delete/README.md) | method | 14 | DELETE by id and query, 405 with `allow`, admin-only removal |
| [app-serve/](app-serve/README.md) | method | 25 | Contract routes: every method, status, `callers` allowed and refused, `PublicWithCallers` |
| [app-raw/](app-raw/README.md) | method | 34 | Raw routes: path pieces, the raw body, HEAD, safety headers added, left out of the docs, path tricks |
| [app-with-route/](app-with-route/README.md) | method | 11 | Hand-built entries: inline, const or function, `callers` set with `with`, the start checks |
| [typed-entry/](typed-entry/README.md) | function | 11 | `rath.typed.entry`: a typed route by hand, summary from `///` |
| [entry/](entry/README.md) | type | 6 | `rath.Entry`: made by `typed.entry`, written as a literal, copied with `with` |
| [input-fields/](input-fields/README.md) | function | 12 | `rath.input.fields`: a schema's fields in declared order |
| [input-kind/](input-kind/README.md) | function | 25 | `rath.input.kind`: the JSON type of each Kavach field type |
| [app-ready/](app-ready/README.md) | method | 40 | Start-up checks: every `RouteError`, `NoSuchField`, `NoAuth`, `PublicWithRoles`, `PublicWithCallers`, `BadCors` |
| [app-handle/](app-handle/README.md) | method | 41 + 1 matrix | One request: Rath's own 400/401/403/404/405/415/422/504, path tricks, refused bodies, a preflight, deadlines, HEAD |
| [app-audit/](app-audit/README.md) | method | 11 | The audit is empty for a good app and reports `dev_errors` |
| [app-run/](app-run/README.md) | method | 14 | `ready`'s errors before listening; places: `main`, a `try` function, a `test`, a task; no `uses Net` refused |
| [app-auth/](app-auth/README.md) | method | 16 | The sign-in check: the user reaches the handler, 401 on each `AuthError`, public routes skip it |
| [app-auth-jwt/](app-auth-jwt/README.md) | method | 20 | Bearer JWTs: key rotation, roles from the token, expired, forged and foreign tokens refused |
| [app-auth-session/](app-auth-session/README.md) | method | 15 | Sealed cookie sign-in, its own cookie name, `still_valid` ending sessions, `require` panics, a cross-site POST refused before sign-in; CSRF and forged cookies are in `signin-session-cookie` |
| [app-auth-oidc/](app-auth-oidc/README.md) | method | 26 | Single sign-on against the `rath_provider` fixture (`Needs: net`): the sign-in redirect, callback tricks, `require`s |
| [app-cors/](app-cors/README.md) | method | 34 | Allow headers, preflights 204/403, hostile origins, unsafe policies give `BadCors` |
| [app-docs/](app-docs/README.md) | method | 14 | OpenAPI at `path/openapi.json`, sign-in unless public, raw routes left out |
| [app-tls/](app-tls/README.md) | method | 11 | HSTS on every answer, empty PEM panics, an `http` origin refused over TLS |
| [app-hsts/](app-hsts/README.md) | method | 14 | `max-age` values; 0 or less refused when compiling, or a panic when worked out while running |
| [app-dev-errors/](app-dev-errors/README.md) | method | 11 | A 5xx's detail and HTML page, 4xx unchanged, secret fields hidden, the audit reports it |
| [app-rate-limit/](app-rate-limit/README.md) | method | 16 | The burst, then 429; per API key and per address; the `ratelimit-policy` header; attacks are in `throttle-by` |
| [app-attempt-limit/](app-attempt-limit/README.md) | method | 5 | Attempts per address: public changes and failed sign-ins, 429 past the limit, proxies, IPv6 /64s |
| [app-idempotency/](app-idempotency/README.md) | method | 24 | A retry runs once; 422 for another body; keys kept to their user and route; the keep-time limits |
| [app-compress/](app-compress/README.md) | method | 20 | The format by `accept-encoding`, at, under and past `min_bytes`, BREACH `no-transform`, `vary`, a strong etag made weak |
| [app-limits/](app-limits/README.md) | method | 8 | `ServeLimits` taken; their effect only shows under `run` |
| [app-trace/](app-trace/README.md) | method | 5 | `trace(follow:)` taken; no trace outside a server |
| [app-mcp/](app-mcp/README.md) | method | 5 | Routes as MCP tools: listed and called; unnamed routes and other sites refused; `NoSuchRoute` |
| [app-deprecate/](app-deprecate/README.md) | method | 2 | Retiring a route: the headers; a sunset before the deprecation refused |
| [app-tenants/](app-tenants/README.md) | method | 7 | Tenants: her own, another's (403), unknown and look-alike hosts (404) |
| [app-webhook/](app-webhook/README.md) | method | 3 | Webhook routes: a signed delivery, a forged one, `GET` refused |
| [devpage-answer/](devpage-answer/README.md) | function | 13 | `rath.devpage.answer`: an HTML page or a problem by `accept`, the status kept, HTML escaped |
| [ctx/](ctx/README.md) | type | 14 | `rath.Ctx`: state and user, made by `context` or by Rath, request ids at their limits |
| [ctx-set-header/](ctx-set-header/README.md) | method | 11 | Headers a handler adds; its own security header kept; `no-transform`; a sign-out cookie |
| [ctx-time-left-ms/](ctx-time-left-ms/README.md) | method | 9 | The caller's deadline, capped at five minutes; none without one; a spent one is 504 |
| [ctx-dev-errors/](ctx-dev-errors/README.md) | method | 9 | Whether the app shows server errors |
| [ctx-added-headers/](ctx-added-headers/README.md) | method | 5 | The headers a handler added, in order |
| [user/](user/README.md) | type | 19 | `rath.User`: its forms and defaults; a public route sees nobody |
| [user-signed-in/](user-signed-in/README.md) | method | 13 | Whether the id is set |
| [user-has/](user-has/README.md) | method | 17 | A role, matched exactly; `Forbidden` from a handler |
| [status/](status/README.md) | interface | 11 | `Status` with a `match`; a 5xx hides its data; a missed variant doesn't compile |
| [api-error/](api-error/README.md) | union | 24 | Each variant's status and code; reasons sent as given; misuses |
| [auth-error/](auth-error/README.md) | union | 8 | Each variant gives 401 with `Bearer`; the reason is never sent |
| [start-error/](start-error/README.md) | union | 15 | Every variant written, printed, compared and matched |
| [no-input/](no-input/README.md) | type | 8 | Handlers with no input; a body field refused; a path piece has no field |
| [no-state/](no-state/README.md) | type | 6 | Apps with no state |
| [context/](context/README.md) | function | 19 | `rath.context`: handlers called directly, in a test and in a task |
| [request/](request/README.md) | function | 22 | `rath.request`: token, body and headers; kept as given |
| [bearer/](bearer/README.md) | function | 11 | `rath.bearer`: the token, or none for each `token` value that has none |
| [session-cookie/](session-cookie/README.md) | function | 15 | `rath.session_cookie`: name, `Max-Age` and flags; 1 second to 400 days; the contract |
| [end-session-cookie/](end-session-cookie/README.md) | function | 9 | `rath.end_session_cookie`: the cookie ended |
| [cookie-ok/](cookie-ok/README.md) | function | 14 | `rath.cookie_ok`: only `__Host-` names |
| [mix-every-method.matrix.toml](mix-every-method.matrix.toml) | mix, matrix | 1 matrix | Every route method × input shape × how the request is signed in |

## Items from the other modules

`secure`, `audit`, `throttle`, `signin`, `signon`, `sso`, `idempotency`, `logs`, `openapi` and `swagger`. `compression.kav` has no `pub(out)` items: it is covered through [app-compress](app-compress/README.md). The single sign-on cases share the fake provider [rath_provider](../fixtures/rath_provider.kav).

| Item | Kind | Cases | About |
|---|---|---|---|
| [secure-request-id/](secure-request-id/README.md) | function | 21 + 1 matrix | A caller's safe request id, or a new one; forged ids refused |
| [secure-headers/](secure-headers/README.md) | function | 11 + 1 matrix | The safety headers on every answer; `no-store` when private |
| [secure-bearer/](secure-bearer/README.md) | function | 22 | The token of an `authorization: Bearer` header |
| [secure-deadline/](secure-deadline/README.md) | function | 20 | A caller's `x-timeout-ms` as a deadline, at most five minutes |
| [audit-finding/](audit-finding/README.md) | type | 6 | What the security audit found |
| [audit-target/](audit-target/README.md) | type | 5 | A route as the audit sees it |
| [audit-run/](audit-run/README.md) | function | 19 | The security audit: attacks sent through `handle` |
| [throttle-by/](throttle-by/README.md) | union | 21 | Rate limits per user, API key or client address; forged `x-forwarded-for` |
| [signin-max-session/](signin-max-session/README.md) | constant | 5 | The longest session: 400 days |
| [signin-session-cookie/](signin-session-cookie/README.md) | function | 26 + 2 matrices | The sealed session cookie; CSRF refused |
| [signin-end-session-cookie/](signin-end-session-cookie/README.md) | function | 14 | The cookie that signs out |
| [signon-sso/](signon-sso/README.md) | type | 5 | Single sign-on's settings |
| [signon-start/](signon-start/README.md) | function | 6 | Sign-in: off to the provider, the flow sealed |
| [signon-finish/](signon-finish/README.md) | function | 14 | The provider's callback: signed in, or a plain 401 |
| [sso-sso-error/](sso-sso-error/README.md) | union | 5 | Why a call to the provider failed |
| [sso-connected/](sso-connected/README.md) | type | 2 | A provider and its keys |
| [sso-connect/](sso-connect/README.md) | function | 11 | Discovery and keys at start; the issuer checked exactly |
| [sso-keys/](sso-keys/README.md) | type | 3 | A provider's keys, shared, fetched at most once a minute |
| [sso-keys-current/](sso-keys-current/README.md) | method | 4 | The keys held now |
| [sso-keys-refresh/](sso-keys-refresh/README.md) | method | 9 | Fetch the keys again, at most once a minute |
| [sso-verified/](sso-verified/README.md) | function | 16 | An ID token checked; bad ones refused |
| [idempotency-fingerprint/](idempotency-fingerprint/README.md) | function | 11 | The fingerprint of a request's body |
| [logs-request-done/](logs-request-done/README.md) | type | 6 | The log event of an answered request |
| [logs-handler-failed/](logs-handler-failed/README.md) | type | 5 | The log event of a handler's server error |
| [logs-sign-in-failed/](logs-sign-in-failed/README.md) | type | 5 | The log event of a failed single sign-on |
| [logs-request/](logs-request/README.md) | function | 14 | Logs an answered request: info, or error for 5xx |
| [logs-failed/](logs-failed/README.md) | function | 7 | Logs a handler's server error |
| [openapi-operation/](openapi-operation/README.md) | type | 6 | One route as the OpenAPI document needs it |
| [openapi-response/](openapi-response/README.md) | function | 20 + 1 matrix | The OpenAPI 3.1 document as an answer |
| [swagger-policy/](swagger-policy/README.md) | constant | 10 | The docs page's content policy |
| [swagger-page/](swagger-page/README.md) | function | 10 | The Swagger UI page, pinned and escaped |
| [swagger-setup/](swagger-setup/README.md) | function | 5 | The docs page's setup script |

## Open questions

Cases were left out for each of these until a maintainer answers in the doc named.

- **guide 3:** `ApiError`'s statuses (400, 401, 403, 404, 409, 503) are read from `extend ApiError: Status` in `src/lib.kav`; the guide names the variants but not their statuses (only `Unavailable` is 503, in guide 9). Proposed: add the statuses to "Ready-made errors".
- **guide 3:** an error whose `status()` is outside 400 to 599 is answered 500 by `typed.kav`; no doc says so.
- **guide 3 / router README:** the order of methods in `allow` when a path has two or more routes.
- **guide 3:** whether a lowercase method (`get`) sent to `handle` gets 405 or 404.
- **design security-model / router README:** whether `/files/%252e%252e/secret` (double-encoded) is refused, or is the plain segment `%2e%2e`. Left out of the path-attack tables.
- **guide 2:** when the body and the query give the same field, which wins (the code takes the body's).
- **guide 2:** whether the content-type check ignores case (`Application/JSON`), and whether `application/<x>+json` types are accepted; the code does both.
- **guide 2:** the answers to the `duplicate-key` and `deep-nesting` bodies of `values.toml`.
- **rath README:** `post(status:)` with a status outside 2xx, or 204 with a JSON body.
- **rath README / guide 7:** whether `callers:` names match case-sensitively.
- **rath README:** `Entry.documented` is never explained; `raw` sets it false and `docs` filters on it.
- **rath README:** whether users may `use rath.input`, `rath.openapi` and `rath.devpage`; the Public API table lists only `rath.typed` and `rath.sso`. Cases for `input-fields`, `input-kind`, `devpage-answer` and `typed-entry` import them.
- **rath README:** `ctx.set_header` with a line break in the value, a header set twice, and headers set by a handler that then fails (the code adds them).
- **rath README:** `rath.bearer` of `bearer abc` (lowercase scheme) or `Bearer  abc ` (extra spaces): the code accepts both.
- **rath README:** the request inside a context from `rath.context` (the code gives `GET /` with no headers).
- **rath README:** `rath.session_cookie` with a key that isn't 32 bytes: a `CryptoError` or a panic.
- **rath README:** `rath.request` with a body and a `content-type` of its own in `headers`: which one `header()` gives.
- **rath README, guide 8:** `App.limits` and `App.trace` act only under `run`, which can't report the port of `127.0.0.1:0` or when it listens, so no case shows a 413, a 431 or a followed trace. Proposed: a public way to serve on a given listener.
- **decision 0011, guide 8:** a way to build an `sso.Connected` without the network, for tests.
- **guide 5:** `auth` called twice, or `auth` then `auth_jwt`: whether the last wins. `tls` after `hsts` keeps `hsts`'s `max-age` in the code; `hsts` after `tls` is undocumented.
- **Kavach 7.7:** whether a named constant (`signin.max_session`) counts as "a number", so `seconds: 34_560_001` written out would be a compile error. Cases use a value worked out while running.
- **cors README:** whether an allowed origin sent in another case (`HTTPS://Shop.Example`) is echoed as sent.
- **rath README:** an invalid idempotency key gives 400 in the code, undocumented; the 409 for a key still running needs two requests at once, which a case can't order.
- **guide 2:** compression of plain `text/*` (the guide lists JSON, HTML, CSS, JavaScript and SVG; the code compresses every `text/*`).
- **devpage.kav:** whether the page keeps the problem's status; `devpage-answer/edges-status-kept` assumes it.
- **rath README:** `secure.request_id`: whether "letters" means ASCII letters only; `secure.deadline`: a negative `x-timeout-ms` becomes "already passed" in the code; `logs.request` writes an empty route as `-`. All undocumented.
- **design security-model:** "logged by pattern, never by path" can't be checked by a case: `RequestDone` holds a time and a random id. Needs a way to catch log events in a case (a fake log sink, a Kavach question).
- **Kavach 13.6:** error codes the cases use but the spec may not give: `private` (a type with private fields made, or a `pub`-only name used, from another package), `always-fails` (Kavach 7.7) for a literal breaking another package's `require`, `no-value` for keeping the result of a function that gives none.
