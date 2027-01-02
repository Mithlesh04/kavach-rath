---
title: "08-orders-mesh"
nav_order: 8
parent: Examples
---

{% raw %}
# 08-orders-mesh

Phase 3's exit test ([roadmap](../roadmap.html)) as an example: a gateway and three services, **orders**, **stock** and **payments**, talking only over mutual TLS, each service with a database of its own. Any process can be killed at any moment, and no order is lost or doubled.

```
client ──HTTP──▶ gateway ──mTLS──▶ orders ──mTLS──▶ stock
                                         └─mTLS──▶ payments
```

- **Mutual TLS between services:** each has a certificate from the company's certificate authority that names it (`CN=orders`), and accepts only callers with one (`app.tls(cert, key, clients: ca)`).
- **A token per call:** each call carries a 60-second token for that service alone, signed with the caller's own key ([guide chapter 7](../guide/07-services.html)). Orders takes calls only from the gateway, stock and payments only from orders (`callers:`).
- **Every step safe to repeat:** an order is saved under the client's own `key` for it (`unique (owner, key)`); the reservation and the charge under the order's id (their primary key). A step done again records nothing new and gives back what the first one recorded.
- **A retry finishes the order:** placing an order is three steps in three services, and a process can stop between any two. The client sends the order again with the same key; orders finds it and does what is left. The gateway keeps nothing, so it can stop at any moment. A key sent again with another item or quantity is refused (422), never taken as the first order.
- **What a retry can't cover:** a client that never comes back leaves its order `placed`, perhaps with stock reserved and payment taken. A real shop also runs a job in orders that finishes, or undoes, orders left `placed` for some minutes ([jobs](../api/jobs.html)); this example leaves it out.
- **Retries inside:** the gateway and orders try each call up to 3 times, with backoff, so a service that restarts within a second is mostly not felt by clients at all.

One program, many roles, chosen by `ROLE`:

| Role | What |
|---|---|
| `gateway` | Signs users in, calls orders for them. Plain HTTP for clients in this test; in production, TLS too |
| `orders`, `stock`, `payments` | The services, each on its own database: `mesh_orders`, `mesh_stock`, `mesh_payments` |
| `keys` | Makes the gateway's and orders' signing keys, as settings |
| `setup` | Makes the three databases, empty |
| `load` | Places orders through the gateway from many tasks, each sent again with its key until it goes through |
| `verify` | Counts what the three databases hold |
| `intrude` | Calls stock claiming to be orders, with the certificate and signing key it is given: stock must refuse |

## The check

`scripts/check-examples.sh` (and its `.ps1` twin) runs it when `RATH_PG_ADDRESS` and `RATH_PG_PASSWORD` are set, as for 06:

1. makes a certificate authority and a certificate for each service with `openssl`, and the signing keys;
2. starts the four, and places one order by hand twice with one key: one order. Its owner sees it and another user doesn't; the key with another order is refused;
3. calls stock claiming to be orders, twice: with a token signed by the gateway's key, and with orders' own key but the gateway's certificate. Stock refuses both (401, 403);
4. places orders from 8 tasks while it kills stock, payments, orders and the gateway in turn, each started again 0.3 seconds later (and checks each was really stopped, and the new one runs), and stops the load 2 seconds after the last is back;
5. counts: every order the client placed is in orders once, confirmed, with one reservation and one charge, and no order is there that the client gave up on.

```
== 08-orders-mesh
  ok    an order goes through every service, and its key places it once
  ok    its owner sees it, another user can't
  ok    its key with another order is refused
  ok    a service refuses a caller it doesn't take
  ok    under load, each process killed in turn: no order lost
        placed 2402 orders, 8 tries again, 0 lost
  ok    every order once, confirmed, with one reservation and one charge
  ok    each process was killed and started again
```

Processes are killed at once (`kill -9`, `Stop-Process -Force`), as in a crash: a plain `kill` lets a Kavach server finish what it is answering. The load must still be running after the last kill, so that every kill happens under load.

| Setting | For | What |
|---|---|---|
| `ROLE` | all | Which role this process plays |
| `PORT` | services | The port to listen on, on `127.0.0.1` |
| `DATABASE_ADDRESS`, `DATABASE_USER`, `DATABASE_PASSWORD`, `DATABASE_TLS` | services, `setup`, `verify` | The PostgreSQL server; `DATABASE_ADMIN` (`shop`) is the database `setup` connects to |
| `CA_FILE`, `CERT_FILE`, `KEY_FILE` | services | The certificate authority, and this service's certificate and key (PEM files) |
| `SIGNING_SEED` | gateway, orders | This service's Ed25519 key, in base64 |
| `CALLER_KEY` | orders, stock, payments | The public key of the service that calls this one, in base64 |
| `GATEWAY_ADDRESS`, `ORDERS_ADDRESS`, `STOCK_ADDRESS`, `PAYMENTS_ADDRESS` | callers | Where each is |
| `LOAD_TASKS`, `LOAD_MS`, `STOP_FILE`, `RUN` | `load` | How many tasks, for how long at most, a file whose arrival ends the load sooner, and the prefix of the order keys |

| File | What |
|---|---|
| [src/main.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/examples/08-orders-mesh/src/main.kav) | The roles: each service started with its database, TLS and keys |
| [src/settings.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/examples/08-orders-mesh/src/settings.kav) | The settings, from the environment |
| [src/mesh.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/examples/08-orders-mesh/src/mesh.kav) | The contract: types, errors and routes the four share |
| [src/peer.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/examples/08-orders-mesh/src/peer.kav) | Calling another service: TLS files, a token per call, kept connections |
| [src/gateway.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/examples/08-orders-mesh/src/gateway.kav) | The gateway |
| [src/orders.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/examples/08-orders-mesh/src/orders.kav) | Orders: saving, finishing and confirming an order |
| [src/ledger.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/examples/08-orders-mesh/src/ledger.kav) | Stock and payments: one row per order |
| [src/tools.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/examples/08-orders-mesh/src/tools.kav) | Keys, setup, load and counting |

{% endraw %}
