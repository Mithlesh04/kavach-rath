---
title: "Services: How They Call and Trust Each Other"
nav_order: 5
parent: Design
---

{% raw %}
# Services: How They Call and Trust Each Other

How Rath services talk to each other safely and reliably. Contracts, typed calls, internal tokens, caller allow-lists, safe retries, deadlines, circuit breakers and the outbox all exist (`contract`, `client`, `rath`, `jobs`), and [examples/08-orders-mesh](../examples/08-orders-mesh.html) shows them surviving crashes under load (Phase 3 of the [roadmap](../roadmap.html)). The security choices are in [decision 0006](../decisions/0006-services-talk-over-mutual-tls.html).

## Contracts: one set of types

The usual failure: service A changes a field, service B still sends the old one, and it breaks in production. In Rath, the routes of a service are values in a small **contract package**, used by the service and by its callers:

```kavach
// package orders_contract: types and routes only, no code that runs;
// `pub(out)`, since other packages use them
pub(out) type NewOrder { … }
pub(out) type Order { … }
pub(out) fn create_order() -> Route<NewOrder, Order, OrderError> {
    contract.route("POST", "/orders")
}

// the orders service
app.serve(orders_contract.create_order(), create, status: 201)

// the billing service, calling it
const order = try client.call(orders_target, orders_contract.create_order(), NewOrder(item: "pen", qty: 2))
```

A change to `NewOrder` is then a compile error in every caller, not an incident. Breaking changes get a new path (`/v2/orders`); additive changes (a new optional field) keep the old one.

## Transport

| Between | Use |
|---|---|
| Browsers and mobile apps → services | HTTP/1.1 or HTTP/2 over TLS, JSON |
| Service → service | HTTP/2 over mutual TLS (Kavach serves HTTP/2 with prior knowledge), JSON; gRPC (`std.grpc`) where a team already uses it |
| Later | Kavach Link: typed, encrypted, over QUIC |

## Trust: zero trust inside the network

1. **Mutual TLS everywhere.** Each service has a certificate from the company's internal certificate authority, short-lived and renewed automatically. A service accepts only clients with such a certificate (`net.listen_tls(…, clients: ca)`), and checks the server's when it calls (`net.connect_tls(…, roots: ca, cert:, key:)`). Only the company's services can connect at all; which one is calling comes from its signing key (point 3).
2. **Caller allow-lists.** A route names the services that may call it; any other service gets 403. The caller is known by the key that signed its internal token (point 3):

   ```kavach
   app.get("/internal/stock/:sku", stock, callers: ["orders", "billing"])
   ```

3. **User identity as an internal token.** The edge checks the user's own token once; then each service signs a new token for each call with its own key (`client.internal_token`): the user's id and roles, the target service as audience, valid for 60 seconds, Ed25519. Each service checks the signature, the audience and the time (`app.auth_jwt(caller_keys, client.internal_issuer, "orders")`), and knows the caller from the key that verified it (`ctx.user.via`). The user's real token never leaves the edge, so a leak inside reaches nothing outside.
4. **Capabilities.** Code that is not granted `Net` can't call out at all; client packages get an allow-list of hosts. A request can't trick a service into calling where it shouldn't (SSRF).
5. **Secrets** (keys, certificates) come from the environment or files the platform mounts, as Kavach secret values.

## Reliability

| Problem | Rath's answer |
|---|---|
| A slow service makes its callers slow | Every call has a deadline. The caller sends what is left of its own (`x-timeout-ms`, from `client.call(…, deadline_ms:)`); the callee sees it as `ctx.time_left_ms()` and answers 504 when it has already passed (done; stopping a handler mid-way when it passes needs Kavach to time-limit a whole call) |
| Retries make an outage worse (retry storms) | Retry only idempotent methods or calls with an `idempotency-key`; exponential backoff with jitter; a retry budget shared by a service's calls (done: `client.call(…, retry:, budget:)`) |
| A failing service is called again and again | A circuit breaker per service: after repeated failures, fail fast for a while, then try one call (done: `client.call(…, breaker:)`) |
| A retried payment charges twice | `idempotency-key` header: `app.idempotency()` keeps each key's answer for a day and returns it again (done, in one instance's memory; a shared store for several instances is planned) |
| An event is lost when a service crashes | The outbox: the change and its event are saved together; a background job, on Kavach's durable journal, sends the event until it is acknowledged |
| An event comes twice | Consumers keep the ids of events they handled and skip repeats |
| Nobody can follow a request across services | The request id and W3C trace context (`traceparent`) go with every call and into every log line |

## Finding each other

Rath doesn't add a service registry. Services are found by name through the platform: DNS in Kubernetes, or a list in settings. Health (`/health`, public) and readiness are routes like any other.

## What a request between two services looks like

```
billing ──mTLS (cert: billing)──► orders
  headers:  authorization: Bearer <internal token: user anna, aud orders, 60 s, Ed25519>
            x-request-id: 5f2c…          traceparent: 00-…
            x-timeout-ms: 2500   (what is left of the caller's deadline)
            idempotency-key: 9b1e…        (on POST)
orders:   client certificate from the CA? → token signed, for orders, not expired? → signing key's id (ctx.user.via) in callers? → time left (else 504)? → handler
```

{% endraw %}
