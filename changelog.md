---
title: "Versions"
nav_order: 8
---

{% raw %}
# Changelog

What changed in each version of Rath. Every package in this repository has the same version.

## Unreleased

- **Needs Kavach 1.3.0** or later (1.0.0 needed 1.1.0). Rath's tests pass on it; two usage cases that waited for Kavach 1.2's fixes now pass.
- **Agent tools** ([decision 0017](decisions/0017-agent-tools-from-routes.html), [guide chapter 12](guide/12-agent-tools.html)): `app.mcp(["GET /orders/:id", …])` serves the routes it names as tools for AI agents over the Model Context Protocol. Each call goes through the app as a request to its route, so sign-in, roles, limits and input checks hold. `StartError` has a new variant, `NoSuchRoute(route:)`, also used by `deprecate`.
- **Webhooks** ([decision 0018](decisions/0018-webhooks-both-ways.html), [guide chapter 13](guide/13-webhooks.html)): `auth.webhook` signs and checks the Standard Webhooks format, checks GitHub's and Stripe's, and refuses addresses on the sender's own network (`target_ok`). `app.webhook(pattern, check, handler)` takes signed deliveries without sign-in or attempt counting; forged ones are 401 and counted.
- **Passkeys** ([decision 0019](decisions/0019-passkeys.html), [guide chapter 14](guide/14-passkeys.html)): `auth.passkey` makes the browser's options and checks registrations and sign-ins (ES256, Ed25519, RS256), from the browser's JSON form.
- **Retiring routes** ([guide chapter 4](guide/04-api-docs.html#retire-a-route)): `app.deprecate(route, since_ms:, sunset_ms:, link:)` adds the `deprecation`, `sunset` and `link` headers, marks the route in OpenAPI, and logs each call as `RetiredCalled`.
- **Tenants** ([decision 0020](decisions/0020-tenants.html), [guide chapter 5](guide/05-security.html#tenants)): `app.tenants(Tenancy.Subdomain(base:) | Tenancy.Header(name:), known:)` names each request's tenant (`ctx.tenant`); a user of another tenant gets 403; `throttle.By.Tenant` limits each tenant on its own.
- **TypeScript clients** ([guide chapter 4](guide/04-api-docs.html#a-typescript-client)): Rath's OpenAPI document checked with openapi-typescript and openapi-fetch, end to end against a running app.
- **Attacks from other stacks' bug reports:** 121 usage cases ([tests/usage/known-bugs](https://github.com/Mithlesh04/kavach-rath/blob/main/tests/usage/known-bugs/README.md)) send Rath what broke Node.js, PHP and Java servers. Rath now refuses:
  - a header value with a line break, from `ctx.set_header` (`rath.header_ok`);
  - control characters in path pieces (`PathError.ControlChar`);
  - look-alike, listed or non-UTF-8 JSON content types (415);
  - a query field given twice (400);
  - Windows device names with a space and Windows wildcards, in `files.safe_path`;
  - a form field given twice, in `uploads.save` (`UploadError.Twice`, 400).
- **Optional sign-in** ([decision 0012](decisions/0012-optional-sign-in-on-public-routes.html), [guide chapter 5](guide/05-security.html#pages-for-everyone-that-know-who-is-signed-in)): `access: Access.Optional` gives a route for everyone whose handler sees the user when one is signed in; a session cookie from another site is refused, and no shared cache keeps its answers. `public: true` is now `access: Access.Public` on every route and on `docs`.
- **Stricter starts and inputs:**
  - `StartError.NotARecord(pattern)`: a typed route whose input is `Json`, a dict, a number or a list is refused when the app starts.
  - A route piece written `[id]` is refused like `{id}` and `<id>`.
  - `contract.parts` refuses `.`, `..` and empty segments in a path piece (`ContractError.BadPiece`), and a `Route` written out is checked by invariants.
  - `paging.next_cursor` requires a position that isn't empty, and 1,024 bytes at most with the purpose.
  - `problem.title_of` requires an error status, 400 to 599.
  - `oidc.same_state` refuses an empty kept state.
  - `router` offers `PathError`, `segments`, `PatternError`, `Piece` and `parse` from its root.
- **Bounded resources:**
  - Idempotency answers are kept up to 64 KiB each and 64 MiB in all; a full store is scanned only once a key may have expired.
  - `jobs.memory.new(most:)` caps the queue, and its buried jobs.
  - Single sign-on's calls to the provider take at most 1 MiB and 15 seconds.
  - Passkey RSA keys take 2048 to 8192 bits.
- **Fixes:**
  - Examples use time zones from no one country.
  - A slow rate limit asked very often now refills; its parts of a token were lost.
  - A `204` answer has no body.
  - `post(status:)` takes 200 to 299.
  - `rath.request` sends one `content-type`.
  - `ratelimit` policy names are checked (`name_ok`).
  - `uploads.save` skips a file input left empty instead of refusing the form.
  - `realtime.origin_ok` takes a default port written out (`chat.example.com:443`).
  - Guide 2 shows an invariant's problem at path `""`, and guide 3 a problem's members in the order Rath writes them.
- **Docs:** the package READMEs answer the open questions of their usage groups (`url`, `router`, `cors`, `paging`, `problem`, `contract`, `client`, `auth`, `jobs`, `doctor`, `config`), each with a case: 4,205 cases in all.

## 1.0.0 (2026-12-31)

The first release, for Kavach 1.1.0.

- **Framework (`rath`):** typed handlers whose input is checked by its type, problem-details errors, OpenAPI and Swagger UI from the types, sign-in by default (JWT, sealed session cookies, single sign-on), roles, CSRF protection, strict CORS, security headers, rate limits, idempotency keys, compression, TLS and mutual TLS, and `app.audit()`.
- **Foundation packages:** `url`, `router`, `problem`, `cors`, `config`, `auth`, `ratelimit`, `contract`, `client`, `realtime`, `paging`, `files`, `uploads`, `jobs` and `doctor`, each usable on its own.
- **Secure defaults for production** ([decision 0015](decisions/0015-production-defaults.html)):
  - Attempts are counted per client address on every app: requests to public routes that change something, and failed sign-ins. Past 30 a minute (bursts of 10), 429. Change it with `app.attempt_limit(limit, proxies:)`.
  - `auth_session(key, still_valid:)` lets an app end a session before its cookie expires.
  - A request starts a trace of its own unless the app says `app.trace(follow: true)`.
  - A room keeps at most 4 members with one key (`join`, `follow` and `talk` take `key:`).
  - `rath.bearer` gives the token as a secret.
- **Hardening:** rate-limit buckets and idempotency keys are capped, so a flood of new names can't fill memory; IPv6 clients count by their `/64`; WebSockets refuse a plain-HTTP origin on the app's own host.
- **Docs:** a guide of 11 chapters, ending with [running in production](guide/11-production.html); a starter template with a security-audit test.
- **License:** Apache-2.0 OR MIT.

{% endraw %}
