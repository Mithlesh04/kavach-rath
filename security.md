---
title: "Security"
nav_order: 9
---

{% raw %}
# Security

## Reporting a problem

If you think you found a security problem in Rath, **do not open a public issue**. Write to the maintainers privately, through a [GitHub security advisory](https://github.com/Mithlesh04/kavach-rath/security/advisories/new), with:

- what an attacker can do,
- the smallest program or request that shows it,
- the Rath and Kavach versions (`kavach --version`).

We answer within a week, fix the problem before saying anything in public, and credit you unless you prefer not.

## What Rath promises

Rath is secure by default: an app gets these protections without asking for them.

| Threat | What Rath does |
|---|---|
| A route left open by mistake | Every route needs sign-in unless it says `access: Access.Public`; an app with such routes and no `auth` doesn't start |
| Mass assignment (`"is_admin": true` in a body) | Body fields the input record doesn't have are refused (422) |
| A body contradicting the path (`{"id": 9}` to `/orders/7`) | Refused (422) |
| Path traversal and route bypass (`..`, `%2e%2e`, `%2F`, `\`, `//`) | Refused (400) before routing |
| Response splitting (a line break from a request in a header) | Path pieces with control characters are 400; `ctx.set_header` refuses a line break (a panic the server answers 500) |
| Parameter pollution (`?qty=1&qty=2`) | A field given twice in the query is 400 |
| Memory or CPU exhausted through Rath's stores | Every store is capped: rate-limit buckets, idempotency keys and their bytes, room members, the memory job queue; full stores aren't scanned on every request |
| CORS misconfiguration | Exact origin matching; `null` never allowed; `*` with credentials stops the app from starting |
| Internals in error answers | Problem details only; a 5xx answer carries its code and request id, never its data |
| Slow or huge requests | Size, time and count limits on every connection (Kavach `ServeLimits`) |
| Log injection through request ids | An incoming `x-request-id` is used only when it is 8–64 safe characters |
| Clickjacking, content sniffing, caching of private data | Security headers on every answer; `cache-control: no-store` for signed-in answers |
| A changed file on the CDN for the docs page | Swagger UI is loaded with Subresource Integrity hashes and a strict content policy |
| A dependency doing more than it should | Kavach grants each dependency only the capabilities listed in `can` |
| Secrets in logs | Kavach's secret values can't be printed, logged or put in a prompt |
| A flood of new names to fill memory (API keys, addresses, idempotency keys) | At most 100,000 rate-limit buckets and 100,000 idempotency keys are kept; IPv6 clients count by their `/64` |
| Cross-site WebSocket hijacking | A socket's `origin` must be the app's own host over HTTPS, or a listed one |
| Password guessing, and Argon2 checks used to load the server | Attempts are counted per client address on every app: public routes that change something, and failed sign-ins; 429 past 30 a minute |
| A stolen session cookie | `auth_session(still_valid:)` ends a session before its cookie expires |
| A client choosing its trace, or tracing everything | Each request starts a trace of its own unless the app follows its gateway's |
| One client pushing everyone out of a room | A room keeps at most 4 members with one key |
| A bearer token in a log | `rath.bearer` gives it as a secret |
| A user of one tenant reaching another's data (tenant-hopping) | `app.tenants`: a signed-in user whose tenant isn't the request's gets 403 before any handler runs |
| A stolen or phished password | Passkeys (`auth.passkey`): a key the device keeps signs for one site only; each challenge is used once; a copied key is caught by its sign count |
| A forged or replayed webhook | `auth.webhook` checks signatures in constant time and refuses timestamps more than five minutes away; `app.webhook` counts refused ones as attempts |
| A webhook address on the sender's own network (SSRF) | `webhook.target_ok` refuses plain HTTP, `localhost`, private, loopback and link-local addresses, and numbers that hide one; deliveries don't follow redirects |
| An AI agent reaching more than it was given | `app.mcp` serves only the routes it names; each tool call goes through the route's sign-in, roles and limits; `tools/list` shows a caller only its own tools; a web page's request needs the CORS policy to allow its origin (DNS rebinding) |

To check your own app, add one test that asserts `app.audit()` is empty: it sends the common attacks through the app ([guide chapter 8](guide/08-testing.html#a-security-audit-in-one-line)).

The full threat model, with what is planned next, is in [docs/design/security-model.md](design/security-model.html).

{% endraw %}
