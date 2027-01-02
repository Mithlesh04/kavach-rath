---
title: "0006. Services talk over mutual TLS, with short-lived signed internal tokens"
nav_order: 6
parent: Decisions
---

{% raw %}
# 0006. Services talk over mutual TLS, with short-lived signed internal tokens

- **Status:** Proposed
- **Date:** 2026-11-12

## Context

In a system of many services, most breaches move sideways: one compromised service calls the others, which trust anything inside the network. A maintainer asked (2026-11-12) for secure communication between microservices. Kavach already has TLS 1.3 with mutual authentication (`net.listen_tls(…, clients:)`, `net.connect_tls(…, cert:, key:)`) and Ed25519 signatures (`std.crypto`).

## Decision (proposed)

1. **No plain-text traffic between services.** Every service listens with TLS and requires a client certificate from the company's internal certificate authority (mutual TLS): only the company's services can connect at all. Which service is calling comes from its signing key (point 2), and the certificate must name that service too, exactly: its common name, a DNS name or a URI equals the service's name (a second check, built 2026-11-13; made exact the same day, after a review found that `billing.…` and `…/billing` let another namespace's workload pass). With SPIFFE ids, the full id is the service's name.
2. **Each service signs its calls with its own key.** An internal token (Ed25519, issuer `internal`, the target service as audience, at most 60 seconds by default, 300 at most) carries the user's id and roles; the signing key's id is the calling service's name. The callee trusts its callers' public keys, and the key that verified a token names the caller (`ctx.user.via`), so a service can't pose as another. The user's own token never leaves the edge.
3. **Routes say which services may call them:** `.get("/internal/stock", stock, callers: ["orders", "billing"])`. Others get 403, even inside the network.
4. **Every call carries a deadline, a request id and trace context;** a service stops work when the deadline has passed.
5. **Retries only where safe:** idempotent methods, or requests with an `idempotency-key`, with backoff and jitter and a retry budget.

The full design is in [design/services.md](../design/services.html).

## Rejected

- **Trusting the network** ("it's internal"): one breach reaches everything.
- **Passing the user's token along:** every service could replay it anywhere it is valid; a leak in any service leaks users' access.
- **A shared secret for all services:** one leak lets anyone pose as any service.

## Progress

Built (2026-11-12): internal tokens (`client.internal_token`), callers known by their signing key (`User.via`), caller allow-lists (`callers:`), mutual TLS on `run` (`app.tls(…, clients:)`) and on calls (`client.Target` with `cert` and `key`), typed contracts and calls. Checked natively (2026-11-12): two services make a typed call over HTTP/2 with an internal token (examples/03-services); and an app with `tls(cert, key, clients: ca)` refuses a client without a certificate in the TLS handshake (`certificate required`) and answers one with a certificate from the CA, over HTTP/2 or HTTP/1.1, with HSTS. To be accepted when the two are combined in one example; deadlines came later (below).

Built (2026-11-13): over mutual TLS, a caller's certificate must also name the service its token is signed by (`signin.caller_ok`, on Kavach's `r.client_cert`); deadlines are passed along (`x-timeout-ms`).

## Consequences

Services need certificates and signing keys; Rath will give a local tool to make a development certificate authority and keys, so mutual TLS is on in development too.

{% endraw %}
