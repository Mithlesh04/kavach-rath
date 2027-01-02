---
title: "realtime"
nav_order: 14
parent: API
---

{% raw %}
# realtime

WebSockets and server-sent events with typed messages, on Kavach's `std.http` (Kavach decision 0092). Needs `Net`.

```kavach
pub type ChatIn = Say(text: String) | Leave
pub type ChatOut = Echo(text: String) | Bye

fn chat(ws: Socket<ChatIn, ChatOut>, ctx: Ctx<NoState>) ! NetError uses Net {
    while true {
        const message = (ws.next() catch _ => break) ?? break
        match message {                                   // every kind of message, or it doesn't compile
            ChatIn.Say(text) => try ws.send(ChatOut.Echo(text: text)),
            ChatIn.Leave => break,
        }
    }
}

app.raw("GET", "/chat", (r, _, ctx) => realtime.socket<ChatIn, ChatOut>(r, ws => try chat(ws, ctx)))
```

| Name | What |
|---|---|
| `socket<I, O>(r, session, trusted: [])` | Accepts a WebSocket after checking the browser's origin; 403 for another site, 400 for a request that isn't one |
| `Socket.next() -> I? ! SocketError` | The next message decoded into `I` (`BadMessage` lists every problem); `none` once the client closed |
| `Socket.send(message: O)`, `Socket.close()` | Sends a message as JSON text; closes |
| `events<O>(r, feed)` | A server-sent event stream |
| `Events.send(value: O, id: "")` | Sends an event: a union's variant name as the event name, its fields as the data |
| `origin_ok(origin, host, trusted)` | The origin check on its own |
| `address_of(r)` | The client's address without its port, as a room member's key for an app without sign-in |

## Rooms (`realtime.room`)

A room sends one message to every member; each member reads its own mailbox on its own task.

```kavach
use realtime.room

const news = room.new_room<Feed>()
app.raw("GET", "/feed", (r, _, _) => realtime.events<Feed>(r, out => try room.follow(news, out, key: realtime.address_of(r))))
const reached = news.send(Feed.Shipped(id: 7))
```

A chat whose WebSocket clients all hear each other:

```kavach
const hall = room.new_room<ChatOut>()
app.raw("GET", "/chat", (r, _, _) => realtime.socket<ChatIn, ChatOut>(r, ws => try room.talk(hall, ws, message => match message {
    ChatIn.Say(text) => {
        const _heard = hall.send(ChatOut.Echo(text: text))
    },
    ChatIn.Leave => ws.close(),
})), access: Access.Public)
```

`talk` reads the socket on its own task and writes the member's mailbox to it on another: Kavach lets one task receive while others send on the same WebSocket.

| Name | What |
|---|---|
| `new_room<O>(most: 10_000, per_key: 4)` | An empty room of at most `most` members, and at most `per_key` with one key, shared by every task and core |
| `Room.join(capacity: 64, key: "") -> Member<O>` | A new member: its `id` and its `inbox`, a channel of up to `capacity` messages. `key` says whose it is (the user's id, or `address_of(r)`); a key past `per_key` members drops its own oldest. No key: the app's own member, not capped |
| `Room.send(message) -> Int` | Sends to every member, never waiting; gives how many got it; drops members too slow or gone |
| `Room.leave(id)`, `Room.size()` | Takes a member out and ends its inbox (twice is fine); how many members |
| `follow(room, out, capacity: 64, key: "")` | Joins and sends each message on a server-sent event stream until the member is dropped or the client goes |
| `talk(room, ws, each, capacity: 64, key: "")` | Joins with a WebSocket: each room message goes out on `ws`, and `each` gets every message the client sends (one that isn't an `I` is skipped), until the client goes or the member is dropped |

**Slow members:** sending uses Kavach's `try_put`. A member whose mailbox is full is dropped and its inbox ends, so its stream closes and the client reconnects (browsers do so by themselves for server-sent events). One slow client never holds up the others, and none silently misses messages while staying connected. A member whose client went away without leaving (its task was cancelled, so it couldn't leave) is dropped at the next send: nothing holds its mailbox any more, so `try_put` fails at once. A full room drops its oldest member to let a new one in. A client that joins again and again, with one key, only replaces its own members, so it can't push others out ([decision 0015](../decisions/0015-production-defaults.html)).

**Cross-site WebSocket hijacking:** a browser sends cookies with a WebSocket upgrade from any site, and CORS doesn't apply. `socket` refuses an upgrade whose `origin` isn't a page over HTTPS on the server's own host, or one of `trusted` (matched as the `cors` package matches). A plain-HTTP page on the same host is refused too, as Rath's CSRF check refuses it, except on this machine (`localhost`, `127.0.0.1`, `[::1]`) for development. Host and port are compared without regard to case; a default port written out (`:443`) is the same site, any other port is not. `decode` refuses a message with a field the type doesn't have.

Kavach answers pings, closes a socket whose message is larger than `max_body_bytes`, and counts each socket as a connection (`max_connections`). Over HTTP/2, sockets and event streams are not offered yet (501).

### Across instances, through PostgreSQL

With several instances behind a load balancer, a room in one process reaches only its own members. PostgreSQL's LISTEN/NOTIFY (`kavach-postgres`) carries the messages between them: every instance publishes with `notify`, and one task per instance, on a connection of its own, hands what arrives to its local room.

```kavach
// Each instance, at start: its own connection, not the pool's (the pool resets it).
const _listener = spawn {
    const db = try pg.connect(settings)
    try db.listen("news")
    while true {
        for note in try db.wait(within: 30.seconds) {
            const event = json.decode<Feed>(note.payload) catch _ => continue
            const _reached = news.send(event)
        }
    }
}

// Anywhere, to tell every instance's room:
try db.notify("news", json.stringify(json.of(Feed.Shipped(id: 7)), 0))
```

A payload is at most 8,000 bytes: send an id and let readers fetch the rest. A notification is delivered once to each listening instance, and is lost for an instance that isn't listening at that moment (restarting, or reconnecting): a client that reconnects should catch up from the database. [examples/06-orders-pg](../examples/06-orders-pg.html) does this with a trigger, so every change sends a notification when it commits, whoever makes it; its end-to-end check runs two instances and sees an order placed on one reach a stream on the other.

The native run of `examples/04-chat` checks a live socket, an event stream and a room.

| File | What |
|---|---|
| [src/lib.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/realtime/src/lib.kav) | The package |
| [src/lib.test.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/realtime/src/lib.test.kav) | Typed decoding, event names |
| [src/room.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/realtime/src/room.kav), [src/room.test.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/realtime/src/room.test.kav) | Rooms; members joining, a slow or gone one dropped, leaving |

{% endraw %}
