---
title: "Use Cases"
nav_order: 2
---

{% raw %}
# Use Cases

What you can build with Rath, and where to start for each. Every example is built as a native executable and checked against real clients by `scripts/check-examples.sh`.

## A JSON API with sign-in

A service that keeps records for signed-in users: input checked by its type, one error type with a status for each case, owners checked in the handler, and the API docs made from the types.

- Start from: [02-orders](examples/02-orders.html), or the template (`sh scripts/new-service.sh ../my-api`).
- Read: [handlers and input](guide/02-handlers-and-input.html), [errors](guide/03-errors.html), [API docs](guide/04-api-docs.html).

```kavach
type NewOrder {
    item: String
    qty: Int

    invariant qty >= 1 and qty <= 100       // a broken rule is a 422 naming the field
}

fn create(input: NewOrder, ctx: Ctx<Store>) -> Order ! OrderError {
    try ctx.state.orders.add(ctx.user.id, input)
}
```

## A web app with sessions

A site where people sign in with a password and stay signed in with a sealed cookie. Changes sent from other sites are refused (CSRF), and sign-in attempts are limited per client address.

- Start from: [05-shop](examples/05-shop.html).
- Read: [security](guide/05-security.html), [settings and data](guide/09-settings-and-data.html).

## Single sign-on

People sign in through Google, Entra ID, Keycloak or any OpenID Connect provider. Rath runs the two routes, checks the ID token, and gives your function the provider's claims to find your user.

- Read: [single sign-on](guide/05-security.html#single-sign-on), and the [rath API](api/rath.html).

## Real time: chat and live feeds

WebSockets and server-sent events with typed messages, and rooms that send one message to every member. One slow client never holds up the others.

- Start from: [04-chat](examples/04-chat.html); live changes across instances in [06-orders-pg](examples/06-orders-pg.html).
- Read: the [realtime API](api/realtime.html).

## Data in PostgreSQL or SQLite

Queries checked when the program is compiled and again at start, rows read into your records, migrations at start, and a readiness route.

- Start from: [06-orders-pg](examples/06-orders-pg.html) (PostgreSQL), [07-notes-sqlite](examples/07-notes-sqlite.html) (one file, no server).
- Read: [settings and data](guide/09-settings-and-data.html).

## Services that call each other

A gateway and services over mutual TLS, sharing typed contracts, so a call's error arrives as a value of the right type. Calls carry deadlines, retry only what is safe to repeat, and keep one HTTP/2 connection.

- Start from: [03-services](examples/03-services.html), then [08-orders-mesh](examples/08-orders-mesh.html): each process killed under load, and no order lost or doubled.
- Read: [services](guide/07-services.html), the [client](api/client.html) and [contract](api/contract.html) APIs.

## Background jobs

Work that runs after the answer, with retries, and that is safe to run twice: kept in your database, in the same transaction as the change it is about (the outbox pattern).

- Read: [background jobs](guide/10-background-jobs.html), the [jobs API](api/jobs.html).

## Passkeys instead of passwords

Users sign in with a fingerprint, a face or a PIN, through a key their device keeps for your site only. Nothing to guess, reuse or phish.

- Read: [passkeys](guide/14-passkeys.html), the [auth API](api/auth.html).

## Tools for AI agents

Your routes, served as tools that AI agents call over the Model Context Protocol (MCP). You name the routes; each call keeps the route's sign-in, roles, limits and input checks, and each caller sees only the tools it may call.

- Read: [agent tools](guide/12-agent-tools.html).

## Webhooks

Receive webhooks from Stripe, GitHub or any Standard Webhooks sender, with forged and replayed ones refused. Send your own, signed, retried as jobs, and never to an address on your own network.

- Read: [webhooks](guide/13-webhooks.html), the [auth API](api/auth.html).

## Files and uploads

Static files with safe paths, and uploads of any size streamed to disk, with their kind checked from their first bytes.

- Read: the [files](api/files.html) and [uploads](api/uploads.html) APIs.

## Only the parts you need

Each foundation package works without the framework: a router, CORS, rate limits, typed settings, problem details, signed tokens. Use one in your own server or library.

- Read: the [packages](api/).

{% endraw %}
