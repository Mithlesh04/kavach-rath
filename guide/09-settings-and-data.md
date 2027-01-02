---
title: "9. Settings and Data"
nav_order: 9
parent: Guide
---

{% raw %}
# 9. Settings and Data

## Settings

Read every setting once, at start, into one record. Every problem is reported together, so a bad deploy says all that is wrong in one message ([config package](../api/config.html)):

```kavach
use config

type Settings {
    port: Int
    origins: [String]
    db_address: String
    secret db_password: String
    secret session_key: String
}

fn load() -> Settings ! ConfigError uses Env {
    const c = config.from_env()
    const s = Settings(
        port: c.int("PORT", default: 8080, min: 1, max: 65_535),
        origins: c.list("CORS_ORIGINS", default: []),
        db_address: c.text("DB_ADDRESS", default: "127.0.0.1:5432"),
        db_password: c.secret_text("DB_PASSWORD"),
        session_key: c.secret_text("SESSION_KEY"),
    )
    try c.done()
    s
}
```

```
settings are not right:
  PORT must be a whole number, not "80a"
  DB_PASSWORD is not set
```

Values come from the environment, or a `.env` file in development (Kavach reads it; never commit it). Secrets stay secret: they can't be printed or logged.

## PostgreSQL

Use the PostgreSQL driver [`kavach-postgres`](../decisions/0009-general-libraries-in-their-own-repositories.html), package `pg`, written in Kavach. It is its own repository, so any program can use it:

```toml
[dependencies]
pg = { git = "https://github.com/Mithlesh04/kavach-postgres", tag = "v1.0.0", can = ["Net"] }
```

Rows come back as your record types:

```kavach
use pg
use pg.{sql}

type Order {
    id: String
    item: String
    qty: Int
}

fn orders_of(db: pg.Client, owner: String) -> [Order] ! pg.PgError uses Net {
    try db.query<Order>(sql"select id, item, qty from orders where owner = $1 order by placed desc", [json.of(owner)])
}
```

- **Types map both ways:** `date`, `time`, `timestamp` and `timestamptz` columns become `std.time` `Date`, `Time` and `DateTime` fields (`timestamptz` in UTC), and a list passed as one value is a PostgreSQL array: `where id = any($1)` with `[json.of(ids)]`. Rath sends dates to clients as ISO 8601 text.
- **Values never go into the SQL text:** write `$1`, `$2`, … and pass the values. A value can't change the query, so there is no SQL injection, whatever a user sends.
- **Queries are `sql"…"` literals, checked when the program is compiled:** unclosed text, `?` for `$1`, a gap in `$n`, or two statements are compile errors, and editors colour the SQL. The wrong number of values is found before anything is sent (`PgError.Invalid`). SQL known only at run time is `pg.dynamic(text)`, which `kavach audit` lists; never pass it a user's text. `db.check<T>(sql)` also compares the result's columns with `T`'s fields, and `pg.explain(error, sql)` shows the SQL with a caret under the problem.
- **Sign-in is SCRAM-SHA-256 only;** cleartext and MD5 are refused, and the server must prove it knows the password. **TLS by default,** asked for first as libpq does, so it works with PostgreSQL 13 and later and through PgBouncer; `direct_tls: true` saves a round trip on PostgreSQL 17 and later.
- A server error keeps its SQLSTATE code and name, the table, column and constraint, never the values (`PgError.Server(e)`).

```kavach
const placed = db.exec(sql"insert into orders (id, owner, item, qty) values ($1, $2, $3, $4)",
    [json.of(id), json.of(owner), json.of(input.item), json.of(input.qty)]) catch e => match e {
    pg.PgError.Server(err) => if err.code == "23505" { fail OrderError.AlreadyExists } else { fail OrderError.Unavailable },
    _ => fail OrderError.Unavailable,
}
```

Columns the record has no field for are skipped, so `select *` survives a migration that adds a column; `db.check<T>(sql)` still warns about them.

## A pool in the app's state

Requests run on every core at once, so an app shares a **pool**, never one `Client` ([examples/06-orders-pg](../examples/06-orders-pg.html) is a whole service built this way):

```kavach
type App {
    db: pg.Pool
}

fn main() ! Error uses Net, Env {
    const s = try load()
    const pool = try pg.pool(pg.Settings(address: s.db_address, user: "shop", password: s.db_password, database: "shop", application: "shop-api"), size: 10)
    try rath.app(App(db: pool))…
}

// orders/store.kav
fn orders_of(app: App, owner: String) -> [Order] ! pg.PgError uses Net {
    try app.db.using(db => try db.query<Order>(sql"select id, item, qty from orders where owner = $1", [json.of(owner)]), within: 2.seconds)
}
```

`pool.using` takes a connection, runs the work and gives the connection back, even when the work fails. `within` bounds the wait when every connection is taken (then `PgError.Busy`, a 503), so requests don't pile up behind a busy database. `pg.pool` opens one connection at once, so wrong settings stop the app at start. Giving a connection back rolls back a transaction left open, so one request's transaction never leaks into the next, and replaces a broken connection.

```kavach
const _ = try pg.transaction(db, tx => {
    const _ = try tx.exec(sql"update stock set qty = qty - $1 where item = $2", [json.of(n), json.of(item)])
    try tx.exec(sql"insert into orders (id, owner, item, qty) values ($1, $2, $3, $4)", [json.of(id), json.of(owner), json.of(item), json.of(n)])
})
```

The transaction is committed when the work succeeds and rolled back when it fails. If a statement inside failed but the work caught the error, PostgreSQL rolls back anyway, and `pg.transaction` says so with `PgError.RolledBack`, so a half-done transaction is never mistaken for a committed one.

Statements that don't depend on each other's results can go in one round trip, as one transaction (all or none): `db.batch([pg.Step(sql: sql"…", params: […]), …])` gives one answer per step (`.rows_as<T>()`, `.changed()`), and a failing step is `PgError.Step(index, error)`. A batch is at most 64 KB.

## Migrations at start

Run the schema's migrations before the app takes requests, so a service never answers with an old schema:

```kavach
use pg.{script}
use pg.migrations.{Migration}

const applied = try pool.migrate([
    Migration(version: 1, name: "orders", sql: script"create table orders (id text primary key, owner text not null, item text not null, qty int not null)"),
    Migration(version: 2, name: "orders by owner", sql: script"create index concurrently orders_owner on orders (owner)", transaction: false),
])
```

A migration's SQL is a `script"…"` literal: several statements, checked when the program is compiled, with no parameters (`pg.dynamic_script(text)` for one read from a file). `pool.migrate` takes a connection, migrates and gives it back (`pg.migrate(db, list)` does the same on a connection you hold). Each migration runs in its own transaction (unless `transaction: false`, which `create index concurrently` needs) and is recorded in `kavach_migrations` with a checksum. Instances starting at once take turns. A migration changed after it was applied, or a database newer than the program, stops the start before anything runs; a failing script stops it with `PgError.Migration(version, name, reason)`, its reason pointing into the script. Never change an applied migration: add the next one.

**Check every query at start,** after the migrations. `db.check<T>(sql)` has the server prepare a query without running it, and compares its columns with `T`'s fields. Write each query once, in a function, so the store runs it and the check finds it; a query that doesn't fit stops the deploy before its first request, with the SQL marked:

```kavach
fn finding() -> Query {
    sql"select id, owner, item, qty, status, placed_at from orders where id = $1 and owner = $2"
}

for q in [placing(), finding(), listing(), cancelling()] {
    const problems = try pool.using(db => try db.check<Order>(q), within: 2.seconds)
    if problems.any(p => not p.warning) {
        print(pg.explain(PgError.Invalid(problems: problems), q))
        cli.exit(1)
    }
}
```

```
error: 42703 (undefined_column): column "state" does not exist
  select id, owner, item, qty, state, placed_at from orders where id = $1 and owner = $2
                               ^^^^^
  hint: Perhaps you meant to reference the column "orders.status".
```

Warnings (a column nothing reads) are printed, and don't stop it. [examples/06-orders-pg](../examples/06-orders-pg.html) does this in `Store.check`.

## Ready, or not

A load balancer or Kubernetes asks whether an instance can take requests. Answer from the database:

```kavach
fn ready(_: NoInput, ctx: Ctx<App>) -> Health ! ApiError {
    ctx.state.db.ping(within: 1.seconds) catch _ => fail ApiError.Unavailable    // 503
    Health(ok: true)
}

app.get("/ready", ready, access: Access.Public)
```

`ping` takes a connection, runs `select 1` and gives it back. `within` bounds the wait for a connection when every one is taken (then `PgError.Busy`), so a busy pool answers 503 instead of keeping the probe waiting, as `pool.using(…, within:)` does for handlers.

**TLS to the database.** `pg.Settings(roots:)` takes your company's certificate authority (PEM) when the server's certificate comes from it; `cert:` and `key:` (a `secret`) give a client certificate when the server asks for one. Unknown authorities and wrong host names are refused. `lifetime:` (30 minutes by default) replaces older connections, so a pool follows a failover or a rotated password. PostgreSQL must use SCRAM passwords (`password_encryption = scram-sha-256`): `pg` refuses MD5. Over TLS, signing in is bound to the server's certificate (SCRAM-SHA-256-PLUS) whenever the server offers it, so a machine in the middle can't relay the password check; `require_channel_binding: true` refuses to sign in without it.

**Behind PgBouncer** (transaction mode), set `pg.Settings(via_pooler: true)`: no server-side statement time limit and no session reset, which PgBouncer can't take. `pool.migrate` then refuses, so run migrations over a direct connection to the server. If PgBouncer has no `max_prepared_statements`, also set `statements: 0`, so each query is sent whole in one round trip.

**Time limits.** Every statement has a time limit, 30 seconds by default (`pg.Settings(timeout:)`, sent to the server as its `statement_timeout`), and connecting waits at most 10 seconds (`connect_timeout:`). A long report or a migration raises `timeout` on its own settings. Results are capped at 256 MB (`max_result:`). The pool resets each connection's session (role, `search_path`, temporary tables, locks) when it is given back, so nothing one request set leaks into the next. Keep database code in one file per feature (`orders/store.kav`, chapter 6).

## SQLite

For a service whose data fits one machine, SQLite needs no database server: the database is one file. Use `kavach-sql`'s package `sqlite`. It has the same shape as `pg`: `sql"…"` literals checked when compiled, rows into your records, `db.check<T>(query)`, `db.migrate(…)` and transactions. It calls SQLite's C library, so the project allows it `unsafe`, and it runs only natively (`kavach build`, `kavach run --native`):

```toml
[dependencies]
sqlite = { git = "https://github.com/Mithlesh04/kavach-sql", tag = "v1.0.0", dir = "packages/sqlite", can = ["Fs"], unsafe = true }
```

```kavach
const db = try sqlite.open(s.db_path)
const applied = try db.migrate(store.migrations())
try rath.app(store.new(db, …))      // one connection, shared by every request
```

Keep one `Db` in the app's state: requests share it, and each statement runs whole before the next starts. A file needs no pool. Questions are `?1`, `?2`, … instead of `$1`. A transaction belongs to the connection, so work that runs one gets a `Db` of its own. [examples/07-notes-sqlite](../examples/07-notes-sqlite.html) is a whole service, with paged lists.

## Logs, traces and metrics

Point the program at an OpenTelemetry collector in `kavach.toml`, and everything below goes there:

```toml
[log.otlp]
endpoint = "http://localhost:4318"
service = "shop"
```

- **Logs:** each request as a `RequestDone` event, with its route pattern (never its path), status, time, request id and trace id.
- **Traces:** each request runs in a span named by its route (`GET /orders/:id`) that continues the caller's `traceparent` in a service that says `app.trace(follow: true)`, so a tracing system shows one request across every service (chapter 7). Add your own spans with `log.span("charge card") { … }`.
- **Metrics,** every 10 seconds: `http.server.request.duration`, how long answers took in seconds, as a histogram under OpenTelemetry's own name, bounds and attributes `http.request.method`, `http.route` and `http.response.status_code`. Its counts are the request counts, per route and status. Count your own with `log.count("orders_placed", 1, attributes: {"plan": "pro"})`, with attributes of few values: never ids.

Without `[log.otlp]`, only the log lines are written (to standard output, or a file `kavach.toml` names), and the rest costs almost nothing.

{% endraw %}
