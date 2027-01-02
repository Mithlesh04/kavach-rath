---
title: "Security Model"
nav_order: 4
parent: Design
---

{% raw %}
# Security Model

Rath's rule: **the safe choice is the default, and the unsafe choice is visible.** The decisions behind it are in [0003](../decisions/0003-secure-by-default.html) and [0006](../decisions/0006-services-talk-over-mutual-tls.html).

## Who we defend against

- **Outside attackers** sending crafted requests: huge, slow, malformed, path tricks, forged headers.
- **Signed-in users** reaching other users' data or functions.
- **Hostile web pages** in a user's browser, calling the API with the user's cookies.
- **A compromised service** inside the network, calling the others.
- **A compromised dependency**, doing more than its job.
- **Mistakes**: a route left open, a secret logged, an error that leaks internals.

## OWASP API Security Top 10 (2023)

| Risk | What Rath does | State |
|---|---|---|
| API1 Broken object-level authorization | Handlers check ownership; the guide's pattern answers "not found" so ids can't be probed; random ids | Pattern, documented |
| API2 Broken authentication | Sign-in required unless `public`; app won't start without `auth`; `app.auth_jwt` with hardened JWT checks (algorithm from the key, no keys from the token, signature, expiry, issuer, audience); `app.auth_session` with sealed cookies and CSRF protection ([0007](../decisions/0007-csrf-by-fetch-metadata.html)); API keys stored as hashes | Done |
| API3 Broken object property-level authorization | Unknown body fields refused; output is a typed record, so a handler returns only the fields its result type has | Done |
| API4 Unrestricted resource consumption | Kavach `ServeLimits` (sizes, times, counts, rate); `app.rate_limit` per user or API key; capped pages (`paging`) | Done; per client address waits for Kavach (K12) |
| API5 Broken function-level authorization | `roles: ["admin"]` on routes (403 without one); a public route can't name roles (refused at start); `ctx.user.has(role)` in handlers | Done |
| API6 Unrestricted access to sensitive business flows | `app.rate_limit` and `app.idempotency` (a retried payment runs once) | Done |
| API7 Server-side request forgery | Kavach capabilities: only code granted `Net` can call out; an outbound allow-list for clients | Capabilities done; allow-list planned |
| API8 Security misconfiguration | Unsafe CORS refuses to start; security headers always; docs need sign-in unless `public` | Done |
| API9 Improper inventory management | The OpenAPI document is made from the code, so it lists every route | Done |
| API10 Unsafe consumption of APIs | Typed clients decode answers into the contract's types, every problem listed (`client`); deadlines and limits on outgoing calls | Typed decoding done; deadlines planned |

## Input

- **Paths** are split, then each piece decoded. `.`, `..`, `%2F`, `\`, `%5C`, empty pieces, bad escapes and a byte 0 are refused (400), never "fixed" (`router/src/path.kav`).
- **Bodies** must be JSON objects sent as JSON; fields the input record doesn't have are refused; a field the path also gives must agree with it (`rath/src/input.kav`).
- **Values** are checked by the input record's types and invariants when it is decoded; every problem is listed in one 422.
- **Sizes and times** are limited by Kavach before Rath sees the request.

## Output

- Errors are problem details. A 5xx answer never carries the error's data; its request id finds the log line.
- Every answer: `x-content-type-options: nosniff`, `x-frame-options: DENY`, `referrer-policy: no-referrer`, `content-security-policy: default-src 'none'; frame-ancestors 'none'`, `cross-origin-resource-policy: same-origin`. Signed-in answers: `cache-control: no-store`.
- The docs page has its own strict content policy, and loads Swagger UI with integrity hashes.

## Checked natively

Built with Kavach and run against real clients (2026-11-12): the examples' checks (`scripts/check-examples.*`: path tricks, sign-in, CSRF, roles, CORS, headers), TLS with HTTP/2 and HTTP/1.1, and mutual TLS refusing a client without a certificate during the handshake.

## Logs

- Each request is logged as a typed event (`RequestDone`) with its **route pattern** (`/orders/:id`), never its path or query string: those carry ids, names and sometimes tokens.
- A handler's server error is logged (`HandlerFailed`) for the people running the service, while the client gets only its code and request id. Kavach prints `secret` fields as `<secret>`, in logs too.
- Levels are set in `kavach.toml` (`[log.levels] RequestDone = "warn"`), and events can go to OpenTelemetry (`[log.otlp]`), with the spans and metrics of each request. A span is named by its route pattern, a metric's attributes are the route, a standard method (else `_OTHER`) and the status: never a path, which can carry ids and tokens.

## Secrets

- Kavach makes environment values secret (`env()`, spec 10.13): they can't be printed, logged or put in a prompt; `reveal(…)` marks the exceptions in review.
- Passwords: Argon2id through `std.crypto`. Tokens: compared in constant time (`crypto.equal`).
- Never in a URL, a log line or an error answer.

## Dependencies

Kavach grants each dependency only the capabilities its entry lists (`can = ["Net"]`); a package without `can` must be pure. Rath's foundation packages are pure, so a service grants them nothing. Packages are fetched over https or ssh only, with no install scripts.

## Planned

- Rate limits and trusted proxies (`x-forwarded-for` only from listed proxies).
- Client-certificate names as a second check on callers between services ([services.md](services.html)), once Kavach gives them; callers are already known by their signing key.
- More checks in `app.audit()` (it already sends the common attacks through an app's `handle`): mass assignment on typed routes that need sign-in (public ones are checked already), oversized bodies, slow requests.

{% endraw %}
