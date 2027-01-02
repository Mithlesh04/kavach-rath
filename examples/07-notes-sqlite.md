---
title: "07-notes-sqlite"
nav_order: 7
parent: Examples
---

{% raw %}
# 07-notes-sqlite

A notes API kept in one SQLite file, through `kavach-sql`'s package `sqlite` ([decision 0009](../decisions/0009-general-libraries-in-their-own-repositories.html)). No database server: the file is the database.

- **One connection in the app's state,** shared by every request: each statement runs whole before the next starts. A file needs no pool.
- **Migrations at start,** before the first request: `db.migrate(store.migrations())`. Each runs once, in its own transaction.
- **Queries as `sql"…"` literals,** checked when the program is compiled, and against the file's schema at start (`Store.check`, with `db.check<Note>`): a query that doesn't fit stops the start with exit code 1, its SQL marked. Values travel apart as `?1`, `?2`, …, so input can't change a query.
- **Lists in pages** ([paging](../api/paging.html)): `GET /notes?limit=20` gives the newest notes and a `next` cursor; pass it back as `?cursor=…` for the page after. Sizes are capped at 100. The cursor is sealed, so a client can neither read nor forge one, and it only says where to resume: the user's own filter still applies.
- **A change in one statement:** `PATCH /notes/:id` with `{"done": true}` changes only the fields sent (`coalesce`), and gives the note back.
- **Each user sees only their own notes:** another user's note is "not found", not "forbidden".
- **Database errors stay private:** the client gets a 503, and the log gets the reason, the SQL marked where it went wrong (with `DEV_ERRORS`, so does the developer).

```
curl -s -H "authorization: Bearer demo-anna" "http://127.0.0.1:8107/notes?limit=2"
{"items":[{"id":3,"body":"three","done":false},{"id":2,"body":"two","done":false}],"next":"Q2x…"}
```

The key that seals cursors is made at each start, so a cursor handed out before a restart is refused after it (400) and the client starts the list again. A service with several instances reads one key from its settings instead.

## Run it

Kavach fetches the driver, from [kavach-sql](https://github.com/Mithlesh04/kavach-sql), at the first build. The example also needs SQLite's library: on Linux and macOS the system's (`libsqlite3-dev`), on Windows a `sqlite3.lib` built once from SQLite's amalgamation (how: `packages/sqlite/tests/native/README.md` in kavach-sql), in a folder the linker searches (`LIB`). SQLite runs only natively, so use `--native` or `kavach build`:

```
kavach run --native src/main.kav
curl -s -H "authorization: Bearer demo-anna" -H "content-type: application/json" \
     -d '{"body":"buy milk"}' http://127.0.0.1:8107/notes
```

| Setting | Default | What |
|---|---|---|
| `PORT` | `8107` | The port to listen on, on `127.0.0.1` |
| `DATABASE_PATH` | `notes.db` | The SQLite file, made at the first start |
| `DEV_ERRORS` | `false` | Show server errors to the caller, the SQL marked where it went wrong (guide chapter 3). For development only |

`scripts/check-examples.sh` checks it end to end, with a second process reading the same file, when `RATH_SQLITE_LIB` names the folder with SQLite's library.

| File | What |
|---|---|
| [src/main.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/examples/07-notes-sqlite/src/main.kav) | Settings, the database, migrations, the query check, sign-in, the route list |
| [src/settings.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/examples/07-notes-sqlite/src/settings.kav) | The settings, from the environment |
| [src/notes.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/examples/07-notes-sqlite/src/notes.kav) | Types, errors and handlers of the notes feature; the paged list |
| [src/store.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/examples/07-notes-sqlite/src/store.kav) | The schema and the queries, over one connection; checking them at start |

{% endraw %}
