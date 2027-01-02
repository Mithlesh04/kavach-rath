---
title: "0003. Secure by default: sign-in, strict input, strict CORS"
nav_order: 3
parent: Decisions
---

{% raw %}
# 0003. Secure by default: sign-in, strict input, strict CORS

- **Status:** Accepted
- **Date:** 2026-11-12

## Context

The most common API vulnerabilities (OWASP API Security Top 10, 2023) are not exotic: a route left open, a user reading another user's object, a body setting a field it shouldn't, CORS trusting any site, internals in error answers. Frameworks make the safe choice opt-in, so it is forgotten. A maintainer asked (2026-11-12) for security as one of Rath's three promises.

## Decision

1. **Every route needs sign-in** unless it says `public: true`. An app with such a route and no `.auth(…)` refuses to start (`StartError.NoAuth`).
2. **Unknown body fields are refused** (422 naming the field). A body field that contradicts the path is refused.
3. **Ambiguous paths are refused** (400): `..`, `.`, `%2F`, `\`, `%5C`, empty segments, bad escapes, a byte 0.
4. **CORS is off** until `.cors(policy)`. Origins match exactly, or by an explicit `https://*.domain` pattern; `null` is never allowed; `*` with credentials refuses to start.
5. **Errors are problem details** (RFC 9457). A 5xx answer carries a code and the request id, never the error's data.
6. **Every answer carries security headers**; signed-in answers carry `cache-control: no-store`.
7. **Request ids** from callers are used only when they are 8–64 safe characters, so they can't forge log lines.

```kavach
rath.app(store.new())
    .auth(sign_in)
    .get("/health", health, public: true)    // the one place a reviewer looks for open routes
    .get("/orders/:id", orders.get)          // needs sign-in: nothing to remember
```

## Rejected

- **Opt-in protection** (an `@Auth` decorator, a middleware to add): forgetting it is silent.
- **Cleaning up bad input** (normalising `..`, dropping unknown fields): the handler and the attacker may then disagree about what was sent.
- **Reflecting the `Origin` header** for convenience: it lets every site act as the user.

## Consequences

- Turning a protection off is visible in review (`public: true`) or needs a change to Rath with a decision record (AGENTS.md section 4).
- Object-level authorization (is this *your* order?) stays the handler's job; the guide shows the pattern, and answering "not found" rather than "forbidden" so ids can't be probed.

{% endraw %}
