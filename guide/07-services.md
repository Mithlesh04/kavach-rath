---
title: "7. Services"
nav_order: 7
parent: Guide
---

{% raw %}
# 7. Services

How a Rath service calls another. The design, with what is planned, is in [design/services.md](../design/services.html).

## Contracts and typed calls

A contract package holds a service's types and its routes as values. Other packages use them, so each is `pub(out)` (Kavach spec 10.1):

```kavach
pub(out) fn create_order() -> Route<NewOrder, Order, OrderError> {
    contract.route("POST", "/orders")
}
```

The service answers the route; callers call it:

```kavach
// the orders service
app.serve(shop.create_order(), create, status: 201)

// the billing service
const order = client.call(orders_target, shop.create_order(), NewOrder(item: "pen", qty: 2), request_id: ctx.request_id) catch e => match e {
    CallError.Failed(OrderError.OutOfStock(item)) => …,   // the other service's error, typed
    other => …,
}
```

A change to `NewOrder`, `Order` or `OrderError` is a compile error in every service using the contract. Calls go over HTTP/2 and TLS, with mutual TLS when the target has `cert` and `key`. The whole round trip is in [examples/03-services](../examples/03-services.html).

A service requires mutual TLS with `app.tls(cert, key, clients: company_ca)`: callers without a certificate from your certificate authority can't even connect.

## Who may call

Each service signs its calls with its own key; the key's id is the service's name. The callee trusts its callers' public keys and names which routes each may call:

```kavach
// billing, calling orders on Anna's behalf
const token = try client.internal_token(billing_key, "orders", ctx.user.id, ctx.user.roles, time.now_ms() / 1_000)
const orders = Target(address: "orders.internal:8443", roots: company_ca, cert: billing_cert, key: billing_tls_key, token: token)

// orders
rath.app(store)
    .auth_jwt(caller_keys, client.internal_issuer, "orders")
    .serve(shop.create_order(), create, status: 201, callers: ["billing"])   // others: 403
```

`ctx.user.id` is the user the call is for, `ctx.user.via` the service that made it. Over mutual TLS, the caller's certificate must also name that service exactly, as its common name, one of its DNS names or one of its URIs, so a token taken from one service is no use over another's connection. Nothing looser counts: in a mesh, `billing.dev.svc.cluster.local` is another namespace's workload. With SPIFFE ids, the full id is the service's name, used as its signing key's id and in `callers:` (`spiffe://cluster.local/ns/prod/sa/billing`). A token lasts 60 seconds and is good for one service only.

The roles in a token are the calling service's word: every trusted key can sign any roles. So a route that only some services may reach names them in `callers:`, besides its `roles:`; then a compromised `reports` service can't call an admin route by claiming the role.

## Rules to follow now

1. **Never trust the network.** Use TLS between services, and mutual TLS where you can.
2. **Never forward a user's token to another service.** Pass what the callee needs (the user id) in a signed form, or as data.
3. **Keep connections:** one `client.links.new()` in the app's state, passed as `links:` to every call, keeps one HTTP/2 connection per service instead of a TCP and TLS handshake per call.
4. **Give every call a deadline:** `client.call(…, deadline_ms: ctx.time_left_ms())` passes on what is left of your own caller's deadline (or a budget of your own), sends it as `x-timeout-ms`, and fails with `CallError.TimedOut` when it is spent; the callee sees it as its `ctx.time_left_ms()`. Kavach's own network waits stop after 30 seconds at most.
5. **Retry only what is safe to repeat:** `GET`, `PUT`, `DELETE`, or a `POST` with an `idempotency-key`. A service makes its `POST`s safe to retry with `app.idempotency()`: a repeat with the same key gets the first answer, and runs nothing.
6. **Pass the request id along:** `client.call(…, request_id: ctx.request_id)`. The trace goes along once a service says `app.trace(follow: true)`, as services behind your gateway should: Kavach's `http.serve` then runs each request in a span that continues the caller's W3C `traceparent`, Rath names the span by its route (`GET /orders/:id`) and logs its `trace_id`, and every call made in the handler, or inside `log.span("name") { … }`, names that span as its parent. One request can then be followed through every service's logs, and with `[log.otlp]` set the spans go to a tracing system that draws it. By default an app starts a trace of its own for each request, so a client on the internet can't pick trace ids or turn tracing on ([decision 0015](../decisions/0015-production-defaults.html)).

{% endraw %}
