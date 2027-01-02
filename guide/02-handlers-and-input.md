---
title: "2. Handlers and Input"
nav_order: 2
parent: Guide
---

{% raw %}
# 2. Handlers and Input

## The shape of a handler

```kavach
fn name(input: P, ctx: Ctx<S>) -> R ! E
```

| Part | What it is |
|---|---|
| `P` | The input record: everything the client sends |
| `Ctx<S>` | The context: `ctx.state` (your app's state), `ctx.user`, `ctx.request_id`, `ctx.request` |
| `R` | The result, sent as JSON |
| `E` | The error type, which knows its HTTP status (chapter 3) |

Routes are listed in one place, so a reviewer sees every endpoint at once:

```kavach
rath.app(store.new())
    .auth(sign_in)
    .get("/orders", orders.list)
    .post("/orders", orders.create, status: 201)
    .get("/orders/:id", orders.get)
    .put("/orders/:id", orders.replace)
    .patch("/orders/:id", orders.change)
    .delete("/orders/:id", orders.cancel)
```

## Where input comes from

Rath fills the input record **by field name** from three places:

| Place | Example | Becomes |
|---|---|---|
| Path | `/orders/:id` with `/orders/7` | `id: 7` |
| Query | `?status=Placed&page=2` | `status: "Placed"`, `page: 2` (only fields the record has) |
| JSON body | `{"item": "pen", "qty": 2}` | `item`, `qty` |

Text from the path and the query becomes a number or `true`/`false` when the field's type says so. A field that is a list takes repeated query values: `?tag=a&tag=b`.

```kavach
/// Filters for listing orders.
pub type Listing {
    pub status: String? = none     // optional: may be left out
    pub page: Int = 1              // has a default
}
```

Three rules keep input unambiguous:

- **A body field the record doesn't have is refused** (422). A client can't set `is_admin` or `price` by sending it.
- **The path wins.** A body that gives a path field another value (`{"id": 9}` to `/orders/7`) is refused (422).
- **A body must be a JSON object sent as `application/json`**; otherwise 415 (another content type), 400 (not JSON, or a query that can't be decoded) or 422 (JSON that isn't an object).

A path piece the record has no field for is caught when the app starts (`StartError.NoSuchField`). So is an input that isn't a record, such as `Json`, `{String: Json}` or a lone `Int` (`StartError.NotARecord`): a handler for `/items/:item_id` takes `ItemRef { item_id: Int }`, never `item_id: Int`.

## Validation is the record's invariants

```kavach
/// What a client sends to place an order.
pub type NewOrder {
    /// What to buy.
    pub item: String
    /// How many, 1 to 100.
    pub qty: Int

    invariant item.len() > 0 and item.len() <= 80
    invariant qty >= 1 and qty <= 100
}
```

A request breaking them gets one 422 listing **every** problem. An invariant belongs to the whole record, so its path is `""`; a field of the wrong type has its own path (`"qty"`):

```json
{"type":"about:blank","title":"Unprocessable Content","status":422,"code":"Invalid",
 "detail":"The request has fields that are not right.","instance":"5f2c…",
 "errors":[{"path":"","problem":"expected invariant `qty >= 1 and qty <= 100`"}]}
```

There is no second set of validation rules to keep in step with the types, and the invariant holds everywhere a `NewOrder` exists, not only in the handler.

## Lists come in pages

A route that lists things must never return all of them: cap the page size and give a cursor to the next page. The [paging package](../api/paging.html) does both safely: `paging.size(input.limit)` is at most 100, and its cursors are sealed, so a client can't forge one to reach other rows.

```kavach
pub type Listing {
    pub cursor: String? = none
    pub limit: Int = 0
}

pub fn list(input: Listing, ctx: Ctx<Shop>) -> Page<Order> ! ApiError { … }   // see the package's README
```

[examples/07-notes-sqlite](../examples/07-notes-sqlite.html) lists notes this way.

## No input, no state

- A handler that needs no input takes `NoInput`: `fn health(_: NoInput, ctx: Ctx<Store>)`.
- An app with no state: `rath.new()`, and handlers take `Ctx<NoState>`.

## Raw routes

For files, uploads of any size, WebSockets and event streams, a route can take the raw request. It gets the path's named pieces, and is left out of the API docs:

```kavach
app.raw("GET", "/assets/*path", (r, p, _) => files.serve(r, "public", p["path"] ?? ""), access: Access.Public)
```

The path piece is already checked: `..`, `%2F` and `\` are refused before routing. Serve a folder with the [`files`](../api/files.html) package rather than passing a piece to `http.file` yourself: it also refuses hidden files (`.env`), device names and links, and answers 304 to a browser that has the file. Save uploads with the [`uploads`](../api/uploads.html) package, `uploads.save(r, dir, rules)`: random names, kinds told by the files' first bytes, sizes capped.

## Real time

WebSockets and server-sent events are raw routes too, with typed messages from the `realtime` package:

```kavach
app.raw("GET", "/chat", (r, _, ctx) => realtime.socket<ChatIn, ChatOut>(r, ws => try chat(ws, ctx)))
app.raw("GET", "/feed", (r, _, ctx) => realtime.events<Feed>(r, out => try feed(out, ctx)))
```

Messages coming in are decoded into a union, so a `match` covers every kind; an upgrade from another site is refused.

A room sends one message to every member. Each reader of a feed joins it with `room.follow`; anything that calls `send` reaches them all:

```kavach
const news = room.new_room<Feed>()
app.raw("GET", "/feed", (r, _, _) => realtime.events<Feed>(r, out => try room.follow(news, out)))
const reached = news.send(Feed.Said(text: "hi"))   // how many members got it
```

Sending never waits. A member whose mailbox is full (64 messages, unless `capacity` says otherwise) is dropped, and its stream ends; the browser reconnects. One slow client never holds up the others. A member whose client went away is dropped at the next `send`. See [examples/04-chat](../examples/04-chat.html).

## Compressed answers

`app.compress()` sends text answers of 1 KB or more (JSON, HTML, CSS, JavaScript, SVG) compressed, in the format the client asks for: brotli, zstd or gzip. A list of 200 orders, 13.8 KB of JSON, shrinks to under a tenth: 1.3 KB in brotli, 1.0 KB in gzip, 0.7 KB in zstd.

```kavach
const app = rath.app(state).get("/orders", orders.list).compress(min_bytes: 1_024)
```

Small answers, images and streamed answers (files, event streams) go out as they are. Each answer that could be compressed says `vary: accept-encoding`, so caches keep one copy per format.

**One exception, for secrets.** An answer that holds a secret *and* repeats something the request sent can leak the secret through its compressed size (the BREACH attack), to someone who can make a signed-in browser send many requests. Rath keeps tokens in headers and cookies, which are not compressed, so most answers are safe. For an answer that does hold such a secret, such as an API key shown once, set `ctx.set_header("cache-control", "no-store, no-transform")`: it is sent uncompressed. Turn compression off where a proxy in front already compresses.

{% endraw %}
