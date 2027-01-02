---
title: "06-orders-pg"
nav_order: 6
parent: Examples
---

{% raw %}
# 06-orders-pg

The orders API of [02-orders](02-orders.html), kept in PostgreSQL through `kavach-postgres`, package `pg` ([decision 0009](../decisions/0009-general-libraries-in-their-own-repositories.html)):

- **A pool in the app's state,** shared by every request on every core. Each store function runs its query with `pool.using(db => …, within: 2.seconds)`, which gives the connection back whatever happens.
- **Migrations at start,** before the first request: `pool.migrate(store.migrations())`. Instances starting at once take turns.
- **Queries as `sql"…"` literals,** checked when the program is compiled, and against the database's schema at start (`Store.check`, with `db.check<Order>`): a query that doesn't fit stops the deploy with exit code 1 before its first request, its SQL marked. Values travel apart as `$1`, `$2`, …, so input can't change a query.
- **Times as `DateTime`:** `placed_at` is a `timestamptz` column read into a `std.time.DateTime` field, sent to clients as ISO 8601 text in UTC (`"2026-11-13T02:24:42.160Z"`), and described as `date-time` in the API docs.
- **One statement to cancel** (`update … where status = 'Placed' returning …`), so two requests at once can't both cancel an order.
- **Database errors stay private:** the client gets a 503, and the log gets the reason (`HandlerFailed`).
- **A readiness probe,** `/ready`: 503 when the database doesn't answer within a second, so a load balancer sends requests elsewhere.
- **Live changes on every instance:** `GET /orders/events` streams the signed-in user's order changes as server-sent events. A trigger sends a notification for each change when it commits (`pg_notify`), whoever makes it; each instance listens on a connection of its own and hands it to a room ([realtime](../api/realtime.html)), so an order placed on one instance reaches its owner's stream on another.
- **A receipt for each order, sent by a background job** ([jobs](../api/jobs.html)): placing an order adds a `receipt` job in the same transaction (the outbox pattern), so there is never an order without its job, or a job without its order. Every instance runs a worker; they claim jobs with `for update skip locked`, so none takes another's job or waits for its lock. The job is safe to repeat (`on conflict do nothing`), and at most two receipts are sent at once across instances (`at_once: 2`, an advisory lock around each claim). `GET /orders/:id/receipt` shows the receipt once it is sent, to the order's owner only. An operator (`demo-ops`) lists buried jobs at `GET /jobs/buried` and tries one again with `POST /jobs/:id/revive`. A scheduled job removes buried jobs over 30 days old, at 03:00 UTC daily, on one instance only.

```
curl -sN -H "authorization: Bearer demo-anna" http://127.0.0.1:8106/orders/events
event: message
data: {"id":"ENILsHpK3oSaxKQmHkEF6j","owner":"anna","status":"Placed"}
```

A notification reaches only the instances listening when it is sent: a client that reconnects reads `GET /orders` to catch up.

## Run it

It needs PostgreSQL 13 or later; Kavach fetches the driver, [kavach-postgres](https://github.com/Mithlesh04/kavach-postgres), at the first build. A throwaway one in Docker:

```
docker run -d --name rath-pg -p 127.0.0.1:55442:5432 \
    -e POSTGRES_USER=shop -e POSTGRES_PASSWORD=<a password> -e POSTGRES_DB=shop postgres:17-alpine
DATABASE_ADDRESS=127.0.0.1:55442 DATABASE_PASSWORD=<the password> DATABASE_TLS=false kavach run --native src/main.kav
curl -s -H "authorization: Bearer demo-anna" -H "content-type: application/json" \
     -d '{"item":"pen","qty":2}' http://127.0.0.1:8106/orders
```

`DATABASE_TLS=false` is only for a database on the same machine. Leave TLS on everywhere else.

| Setting | Default | What |
|---|---|---|
| `PORT` | `8106` | The port to listen on, on `127.0.0.1` |
| `DATABASE_ADDRESS` | `127.0.0.1:5432` | The database, as `host:port` |
| `DATABASE_USER`, `DATABASE_NAME` | `shop` | Who to sign in as, and which database |
| `DATABASE_PASSWORD` | (required) | Kept `secret`: never printed or logged |
| `DATABASE_TLS` | `true` | TLS to the database |
| `DATABASE_POOL` | `10` | The most connections open at once |
| `DEV_ERRORS` | `false` | Show server errors to the caller, the SQL marked where it went wrong (guide chapter 3). For development only |

`scripts/check-examples.sh` checks it end to end, with two instances, when `RATH_PG_ADDRESS` and `RATH_PG_PASSWORD` are set.

| File | What |
|---|---|
| [src/main.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/examples/06-orders-pg/src/main.kav) | Settings, the pool, migrations, sign-in, the route list |
| [src/settings.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/examples/06-orders-pg/src/settings.kav) | The settings, from the environment |
| [src/orders.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/examples/06-orders-pg/src/orders.kav) | Types, errors and handlers of the orders feature |
| [src/store.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/examples/06-orders-pg/src/store.kav) | The schema (with the trigger) and the queries, over the pool; an order and its receipt job in one transaction |
| [src/live.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/examples/06-orders-pg/src/live.kav) | Listening for changes, and each user's stream of them |
| [src/queue.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/examples/06-orders-pg/src/queue.kav) | The jobs table and `PgQueue`, the `jobs.Queue` in PostgreSQL; checking queries at start |
| [src/ops.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/examples/06-orders-pg/src/ops.kav) | Buried jobs listed and revived, for the `ops` role; each revive logged with who asked; the daily job that prunes old ones |

{% endraw %}
