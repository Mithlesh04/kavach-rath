---
title: "0002. A handler takes one input record and a context"
nav_order: 2
parent: Decisions
---

{% raw %}
# 0002. A handler takes one input record and a context

- **Status:** Accepted
- **Date:** 2026-11-12

## Context

A handler needs the request's data (path pieces, query, body) and things that are not data: who is asking, the database pool, the request id. FastAPI fills many parameters by name and type with `Depends`; NestJS uses decorators and a dependency-injection container. Kavach has no decorators and no runtime reflection, and a maintainer chose (Kavach decision 0085) that handlers take **one record**, decoded with `json.decode`, its schema from `json.schema`.

## Decision

A handler is `fn(P, Ctx<S>) -> R ! E`:

- `P`, the **input record**: path pieces, query fields and JSON body fields, filled by name. Its invariants are the validation. Its schema is the OpenAPI schema.
- `Ctx<S>`, the **context**: `state` (the app's shared state of type `S`, such as a database pool), `user`, `request_id` and `request`.
- `R`, the result, sent as JSON. `E`, the error, which implements `Status`.

```kavach
type OrderRef {
    id: String          // from `/orders/:id`
}

fn get(input: OrderRef, ctx: Ctx<Store>) -> Order ! OrderError {
    const order = ctx.state.find(input.id) ?? fail OrderError.NotFound
    if order.owner != ctx.user.id {
        fail OrderError.NotFound
    }
    order
}
```

## Rejected

- **Data and services in one record:** the input record would hold values that are not data (a database pool), and its schema would no longer be the API.
- **A container that fills parameters by type:** needs reflection or code generation, hides where things come from, and turns mistakes into start-up errors instead of compile errors.
- **Closures over state for each route** (`app.get("/x", (i, c) => get(i, c, db))`): works, but every route repeats the wiring.

## Consequences

- Handlers are tested by calling them with `rath.context(state, user)`; nothing is mocked.
- A handler needing no input takes `NoInput`; an app with no state uses `rath.new()` and `Ctx<NoState>`.
- The input record's fields must have unique names across path, query and body; the path wins, and a body that says otherwise is refused (decision 0003).

{% endraw %}
