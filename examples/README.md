# Examples

Small services that show how to use Rath. Each is a Kavach project in the workspace, so `kavach test` at the root checks them.

| Example | Shows |
|---|---|
| [01-hello](01-hello/README.md) | The smallest service: two public routes and the API docs |
| [02-orders](02-orders/README.md) | Shared state, sign-in, invariants as validation, error types, ownership checks, CORS, handler tests |
| [03-services](03-services/README.md) | Two services sharing a contract; a call whose error arrives typed |
| [04-chat](04-chat/README.md) | A WebSocket chat and an event feed with typed messages |
| [05-shop](05-shop/README.md) | A complete small service in feature folders: settings, passwords, session cookies, roles, orders |
| [06-orders-pg](06-orders-pg/README.md) | Orders kept in PostgreSQL: a pool in the state, migrations at start, checked queries, a readiness probe, live changes across instances (LISTEN/NOTIFY) |
| [07-notes-sqlite](07-notes-sqlite/README.md) | Notes kept in one SQLite file: migrations and query checks at start, paged lists with sealed cursors, a change in one statement |
| [08-orders-mesh](08-orders-mesh/README.md) | A gateway and three services over mutual TLS, each step safe to repeat: killed one by one under load, no order lost or doubled (Phase 3's exit test) |
