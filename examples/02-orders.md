---
title: "02-orders"
nav_order: 2
parent: Examples
---

{% raw %}
# 02-orders

An orders API with the parts a real service has:

- **Sign-in** with a bearer token (a demo `sign_in`; real services use signed tokens);
- **Shared state** on every core (`Shared`), reached as `ctx.state`;
- **Validation as invariants** on `NewOrder`;
- **Its own error type**, whose statuses are an exhaustive `match`;
- **Ownership checks**: another user's order is "not found", and ids are random;
- **CORS** for one web shop, **docs** at `/docs`;
- **Handler tests** that call handlers directly, with no server.

```
PORT=8080 kavach run --native src/main.kav
curl -s -H "authorization: Bearer demo-anna" -H "content-type: application/json" \
     -d '{"item":"pen","qty":2}' http://127.0.0.1:8080/orders
curl -s -H "authorization: Bearer demo-liam" http://127.0.0.1:8080/orders     # []: not Anna's orders
```

Open `/docs` and **Authorize** with `demo-anna` to try every route.

| File | What |
|---|---|
| [src/main.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/examples/02-orders/src/main.kav) | Settings, sign-in, the route list |
| [src/orders.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/examples/02-orders/src/orders.kav) | Types, errors and handlers of the orders feature |
| [src/store.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/examples/02-orders/src/store.kav) | The in-memory store, shared across cores |
| [src/orders.test.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/examples/02-orders/src/orders.test.kav) | Handler stories |

{% endraw %}
