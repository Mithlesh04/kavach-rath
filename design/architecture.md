---
title: "Architecture"
nav_order: 2
parent: Design
---

{% raw %}
# Architecture

## Packages

Rath is two layers ([decision 0001](../decisions/0001-own-repository-two-layers.html)). Foundation packages never use the framework.

```
                 ┌──────────────────────────── rath ────────────────────────────┐
your service ──► │ App<S> · Ctx<S> · User · Status · ApiError · run() · audit() │
                 │ modules: routes · setup · pipeline · typed · input · secure  │
                 │          signin · signon · sso · throttle · idempotency ·    │
                 │          answers · logs · audit · openapi · swagger          │
                 └──┬────────┬────────┬────────┬────────┬────────┬──────────────┘
                    │        │        │        │        │        │
                 router   problem    cors     auth   contract   url    ◄── foundation, used by rath
                    │                          │                 ▲
                    └──────────── url ─────────┘                 │
                 also used by rath: ratelimit · trace      beside rath: config · client · realtime · paging · files
                 Kavach std: http (server, limits, streams, sockets) · net (TLS) · json · crypto · base64 · log
```

| Package | Job | Capabilities |
|---|---|---|
| `url` | Percent-encoding and query strings | none |
| `router` | Which route answers a method and path; refuses unsafe paths | none |
| `problem` | Error answers as problem details (RFC 9457) | none |
| `cors` | Cross-origin policy: checking, matching, preflight answers | none |
| `config` | Typed settings from the environment | `Env` |
| `auth` | Signed tokens, sealed session cookies, API keys, single sign-on checks (OpenID Connect) | none |
| `ratelimit` | Token buckets, `RateLimit` headers, the client behind proxies | none |
| `contract` | Routes as values, shared by a service and its callers | none |
| `client` | Calling a service through its contract, safe retries | `Net`, `Clock`, `Random` |
| `realtime` | WebSockets and server-sent events, typed; rooms | `Net` |
| `paging` | Capped page sizes and sealed cursors | none |
| `files` | Static files, safely | `Fs.read` |
| `uploads` | Uploads from forms, safely | `Fs`, `Net` |
| `rath` | The app: routes, typed handlers, sign-in, docs, the request pipeline | `Net` (to serve) |

## The path of a request

```
Kavach http.serve (every core)
  limits: header size and time, body size and rate, connections, requests in flight
        │
        ▼
App.handle
  1. request id      caller's x-request-id if safe, else a new random one
  2. preflight       OPTIONS + access-control-request-method → cors.preflight → 204 or 403
  3. route           router.find(method, path) → route + named pieces | 404 | 405 + allow | 400
  4. sign-in         unless public: with cookie sign-in, an unsafe request from another site → 403;
                    app.auth(request, state) → User | 401 + www-authenticate;
                    roles → 403; callers (and, over mutual TLS, the certificate's names) → 403
  5. rate limit      app.rate_limit: a bucket per user, key or address → 429 + retry-after;
                    RateLimit headers on every answer
  6. deadline        x-timeout-ms already spent → 504
  7. idempotency     app.idempotency: a repeated key → the first answer replayed; the key with
                    another body → 422; the first still running → 409
  8. input           path + query + JSON body → one object (input.gather), unknown fields refused
                     → json.decode_value<P> with invariants → every problem in one 422
  9. handler         handler(input, Ctx(state, user, request_id, request)) → R | E
 10. answer          R as JSON with the route's status | E as a problem with E.status()
 11. headers         security headers, x-request-id, HSTS (with TLS), CORS headers,
                    no-store when signed in; a HEAD answer goes out whole (Kavach sends its headers only)
 12. log             RequestDone(method, route pattern, status, ms, request id, trace id, user):
                    info, or error for 5xx; a handler's 5xx error as HandlerFailed;
                    a failed single sign-on as SignInFailed; the
                    http.server.request.duration histogram (seconds) by method,
                    route and status; the span named by route
```

Steps 2 to 7 happen **before the body is decoded**: an unknown route, a refused origin or a missing token costs almost nothing. Kavach's limits (step 0) refuse oversized or slow requests before Rath sees them.

## Typed handlers

`app.get(pattern, handler)` is generic in the handler's input `P`, result `R` and error `E`. It stores a plain function `fn(Request, [String: String], Ctx<S>) -> Response` that does steps 5 to 7 for those types, plus an `Operation` (the schemas of `P`, `R` and `E`) for the OpenAPI document. So the app holds routes of many types in one list, and dispatching a request costs one function call.

## Start-up checks

`App.ready()` (called by `run`) refuses to start when:

- two routes clash (`GET /orders/:id` twice), or two routes name the same piece differently (`/users/:id` and `/users/:name/x`);
- a path names a piece the input record has no field for (`/items/:item_id` with an input that has no `item_id`);
- a route needs sign-in and the app has no `auth`;
- a public route names `roles` or `callers`;
- the CORS policy is unsafe.

These are mistakes found at the first `kavach run`, not by a user in production.

## Shared state

An app's state `S` is given to every handler as `ctx.state`. Requests run on every core at once, so anything in the state that changes must be a Kavach `Shared` value (spec 6.2), or live outside the process (a database). Kavach makes other sharing impossible: values are copied, never shared by accident.

{% endraw %}
