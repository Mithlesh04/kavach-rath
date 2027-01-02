---
title: "6. Project Layout"
nav_order: 6
parent: Guide
---

{% raw %}
# 6. Project Layout

Group code **by feature**, not by kind. One folder per feature holds its types, handlers and storage, so a change to "orders" stays in `orders/`. There are no controller, service and module files per feature.

```
shop-api/
├── kavach.toml              dependencies, with the capabilities each may use
├── kavach.lock              exact versions (commit it)
├── .env                     local settings and secrets (never commit it)
├── src/
│   ├── main.kav             reads settings, builds the app, lists every route, runs
│   ├── app.kav              the app's state record (pools, clients, settings)
│   ├── auth.kav             the sign-in function
│   ├── orders/
│   │   ├── types.kav        Order, NewOrder, OrderRef, OrderError and its statuses
│   │   ├── handlers.kav     create, get, list, cancel: the HTTP-facing functions
│   │   ├── rules.kav        business rules, pure where possible
│   │   ├── store.kav        database queries (the only file using `pg`)
│   │   └── handlers.test.kav   stories calling handlers directly
│   └── payments/
│       └── …
└── migrations/
    └── 0001-create-orders.sql
```

[examples/05-shop](../examples/05-shop.html) is a working service laid out this way (with `settings.kav` for its settings, and no `rules.kav` or `auth.kav`: its features are small).

## Rules that keep it clean

- **`main.kav` lists every route.** One file shows the whole API and every `access: Access.Public`.
- **Handlers are thin:** read input, call rules and the store, return. Business rules live in `rules.kav`, pure functions that `kavach test` checks with generated inputs.
- **Only `store.kav` uses the database.** Kavach's capabilities make it visible: functions that reach the database through `pg` say `uses Net`, and `kavach query uses Net` lists every function that can reach the network, so one that shouldn't stands out in review. Handlers and rules that don't need the network are pure, and `kavach test` checks them with generated inputs.
- **No file over 500 lines** (Kavach spec 12.1): when a feature grows, split by responsibility (`handlers.kav` into `handlers/orders.kav` and `handlers/returns.kav`).
- **Features depend on each other in one direction only.** `payments` may call `orders` functions, never the other way round, and neither touches the other's tables. Kavach's `[architecture]` rules (spec 12.4) enforce it, with a compile error naming the file and line that breaks it:

  ```toml
  [architecture.modules]
  "src/payments" = { may_use = ["src/orders"] }
  "src/orders"   = { may_use = [] }
  ```

## Several services

Each service is its own Kavach project. Types shared by a service and its callers go in a small **contract package** (types and routes only), in a workspace with the services:

```
shop/
├── kavach.toml            [workspace] members = ["contracts/*", "services/*"]
├── contracts/orders/      types and route definitions, no running code
├── services/orders/
└── services/billing/
```

[Chapter 7](07-services.html) shows how services call each other.

{% endraw %}
