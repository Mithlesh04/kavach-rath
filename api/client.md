---
title: "client"
nav_order: 3
parent: API
---

{% raw %}
# client

Calling another service through its contract. Needs `Net`, and `Clock` and `Random` to wait between retries: grant them with `can = ["Net", "Clock", "Random"]`.

```kavach
use client
use client.{CallError, Target}

const orders = Target(address: "orders.internal:8443", roots: company_ca, cert: my_cert, key: my_key, token: internal_token)
const order = client.call(orders, shop.create_order(), NewOrder(item: "pen", qty: 2), request_id: ctx.request_id) catch e => match e {
    CallError.Failed(OrderError.OutOfStock(item)) => …,    // the other service's own error, typed
    CallError.Refused(status, code) => …,                   // a problem that isn't one of the route's errors
    CallError.Network(reason) => …,
    other => …,
}
```

- **Typed both ways:** the result is the route's `R`; an error answer is rebuilt into the route's `E` from its problem details (`code` and `data`), so a caller matches on another service's errors as on its own.
- **HTTP/2 over TLS** by default, checked against `roots` (the company's certificate authority); with `cert` and `key`, mutual TLS. `tls: false` only for a local test.
- **The request id goes along** (`x-request-id`), so one request can be followed through every service.
- **The token** is a `secret` field, sent only as the bearer token of the service it is for.

| Function | Gives |
|---|---|
| `call<P, R, E>(target, route, input, request_id: "", retry: Retry(), idempotency_key: "", breaker: none, deadline_ms: none, budget: none, links: none)` | The result, or `CallError<E>` (`Open` while the breaker is open, `TimedOut` past the deadline) |
| `links.new()` | Connections kept for every call and task: one per service |
| `retryable(method, status, has_key)` | Whether a failure may be retried: only safe calls (`GET`, `PUT`, `DELETE`, or with an idempotency key), only after no answer or 502/503/504 |
| `backoff_cap(retry, n)` | The most to wait before attempt `n`: exponential, capped; the wait is random up to it (full jitter) |
| `build(method, pattern, input, authority, token, request_id)` | The HTTP/2 request, without sending it |
| `answer<R, E>(status, body)` | The result or error an answer holds |
| `breaker.new_breaker(failures, open_ms)` | A circuit breaker for one service |
| `budget.new_budget()` | A retry budget for one service: retries stop when it runs low |

`build` and `answer` are pure: tests run a call end to end through a Rath app with no network ([examples/03-services](../examples/03-services.html)).

**Internal tokens:** `internal_token(key, audience, user, roles, now)` signs a 60-second token for one target service with the calling service's own key (its `kid` is the service's name); the callee checks it with `app.auth_jwt(caller_keys, client.internal_issuer, "<its name>")` and limits routes with `callers: […]`.

**Kept connections:** `links: service_links` (one `client.links.new()` in the app's state) sends every call to a service on one HTTP/2 connection, made by the first call and again when the server says it is going away (GOAWAY) or the connection breaks. Each call then skips the TCP and TLS handshakes. Calls from many tasks are sent on it at once, each on a stream of its own. A Kavach server answers them at once too, up to 100 per connection, so a slow call doesn't hold up the others. Without `links`, each call opens a connection of its own.

**Retries:** off by default (`Retry(attempts: 1)`); `retry: Retry(attempts: 3)` retries safe calls with exponential backoff and full jitter. A `POST` is retried only with an `idempotency_key`, which the service must honour. Connecting waits at most 5 seconds.

**Circuit breaker:** `breaker: orders_breaker` (one `client.breaker.new_breaker(failures: 5, open_ms: 10_000)` per service, kept in the app's state) fails calls at once with `CallError.Open` after 5 server failures in a row (no answer, or 5xx), for 10 seconds; then one trial call goes through, and its result closes or reopens it. Business errors don't count.

**Retry budget:** `budget: orders_budget` (one `client.budget.new_budget()` per service, in the app's state) lets retries go out only while the budget lasts: each retry costs a token, each success gives back a tenth, so retries stop by themselves when a whole service struggles (gRPC's retry throttling).

**Traces:** a call sends the current span as the callee's parent (`traceparent`): the handler's, or a `log.span("name") { … }` it is in, so a tracing system shows the call under the request.

**Deadlines:** `deadline_ms: ctx.time_left_ms()` sends what is left as `x-timeout-ms`, so the callee knows (Rath answers 504 when it has already passed); retries never wait past it.

## Details

- **An error answer that isn't JSON** (a proxy's HTML page) is `Refused(status, "")`.
- **A problem with the route's code but data that doesn't fit** its variant is `Refused(status, code)`, not `Failed`.
- **An empty request id** sends no `x-request-id`.
- **The deadline is checked before the breaker:** with no time left and an open breaker, `call` fails with `TimedOut`.
- **`Breaker.is_open`** stays true while the one trial call is out; a trial that succeeds closes it, one that fails keeps it open.
- **Methods are capitals,** as contract routes write them: `retryable("get", 503, false)` is `false`.
- **`Links` owns its connections:** don't close one that `find` gives. One that breaks or that the service closes says it is going away, and `find` then gives `none`.

| File | What |
|---|---|
| [src/lib.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/client/src/lib.kav), [src/lib.test.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/client/src/lib.test.kav) | The package, and a call's place in a trace |
| [src/breaker.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/client/src/breaker.kav), [src/breaker.test.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/client/src/breaker.test.kav) | The circuit breaker, and a service's bad minute |
| [src/budget.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/client/src/budget.kav), [src/budget.test.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/client/src/budget.test.kav) | The retry budget |

{% endraw %}
