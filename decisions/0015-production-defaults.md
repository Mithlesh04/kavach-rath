---
title: "0015. Production defaults: attempt limits, a session check, own traces, room caps"
nav_order: 15
parent: Decisions
---

{% raw %}
# 0015. Production defaults: attempt limits, a session check, own traces, room caps

- **Status:** Accepted
- **Date:** 2026-12-30

## Context

A security review before the first release (2026-12-30) found five gaps in what an app gets by default:

- **Sign-in attempts aren't limited.** An app has one rate limit. By user, it skips public routes (a sign-in route) and requests whose sign-in fails, so passwords can be guessed without limit, and each guess costs an Argon2 check.
- **A session can't be ended early.** A sealed cookie is checked against nothing on the server. A stolen cookie, or a role taken away, keeps working until the cookie expires.
- **A client chooses its trace.** `follow_trace` was on by default, so a client on the internet could pick its trace ids and turn tracing on for every request it sends.
- **Anyone can empty a room.** A full room drops its oldest member, so one client joining again and again pushes everyone else out.
- **The bearer token is plain text.** `rath.bearer` gives the token as a `String`, which a program could log.

## Decision

1. **Attempt limits, on by default.** Every app counts *attempts* per client address: requests to public routes that change something (not `GET`, `HEAD` or `OPTIONS`), and requests whose sign-in fails. Past the limit, 429 with `retry-after`; a public route's handler doesn't run. The default is 30 a minute, with bursts of 10. Behind a proxy or load balancer, list it, or every client shares its address:

   ```kavach
   app.attempt_limit(ratelimit.Limit(requests: 30, window_ms: 60_000, burst: 10), proxies: ["10.0.0.5"])
   ```

   Public `GET`s (health checks, docs, public pages) aren't attempts, so a proxy left unlisted never blocks them.
2. **An optional session check.** `auth_session(key, still_valid: f)` calls `f(user, state)` on every request with a cookie; `false` is a 401. The app keeps what it needs, such as a sign-out time per user, in its state.
3. **Own traces by default.** `follow_trace` is `false`: each request starts a trace of its own. Services behind your gateway call `app.trace(true)`.
4. **Room caps per member key.** `join`, `follow` and `talk` take the member's `key` (the user's id or the client's address). A room keeps at most `per_key` members with one key (default 4): a fifth drops that key's own oldest member, never someone else's, so a client that reconnects replaces its old connection. Members joined without a key (the app's own) aren't capped.
5. **The bearer token is a secret.** `rath.bearer(r) -> secret String?`. An `auth` function that looks the token up uses `reveal` once, where `kavach audit` shows it.
6. **License:** Apache-2.0 OR MIT, as Kavach.

## Rejected

- **Per-route limits** (`limit:` on each route): more flexible, but every app must remember to add one to its sign-in route. The attempt limit covers them all without a line.
- **Server-side sessions:** exact, but they need a store shared by every instance, and a lookup on every request. The optional check gives the same where an app needs it.
- **Only documenting the gaps:** a default an app must remember to change is not secure by default ([decision 0003](0003-secure-by-default.html)).

{% endraw %}
