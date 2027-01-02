---
title: "0004. Route patterns are written `/orders/:id`"
nav_order: 4
parent: Decisions
---

{% raw %}
# 0004. Route patterns are written `/orders/:id`

- **Status:** Accepted
- **Date:** 2026-11-12

## Context

The first design wrote path pieces as `/orders/{id}`, as OpenAPI does. In a Kavach string, `{id}` is interpolation: the pattern would have to be written `"/orders/\{id}"`.

## Decision

Named pieces are `:name`, the rest of a path is `*name` (last only), as Express, Fastify and Gin write them:

```kavach
app.get("/orders/:id", orders.get)
    .get("/files/*path", files.download)
```

Names are lowercase letters, digits and `_`, so each matches a field of the input record. The OpenAPI document shows them as `{id}`.

## Rejected

- **`{id}` with escapes:** every route would need `\{`; a forgotten escape is a compile error at best and a wrong route at worst.
- **Raw strings** (`r"/orders/{id}"`): easy to forget, and different from every other string.

## Consequences

A pattern can't have a piece that starts with `:` or `*` as fixed text. No API we know of needs one.

2027-01-01: since Kavach's quoted text became plain, `"/orders/{id}"` could have been read as a named piece too. A maintainer kept `:id` as the only form; a piece written `{id}`, `<id>` or `[id]` is refused when the app starts, with a `BadName` that names it.

{% endraw %}
