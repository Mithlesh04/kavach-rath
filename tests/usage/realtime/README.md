# realtime

Usage cases for the `realtime` package: WebSockets and server-sent events with typed messages, the origin check against cross-site WebSocket hijacking, and rooms that send one message to every member ([package README](../../../packages/realtime/README.md)). The package needs `Net`; [project.toml](../project.toml) grants it `Net` and `Clock`. Format: [format.md](../format.md).

Most cases need no network. `socket` and `events` answer a `Request` value, `decode` and `origin_ok` are pure, and rooms are channels in one process. Cases about what a session or a feed does on a real connection (`Socket.next`, `Socket.send`, `Socket.close`, `Events.send`, `follow`, `talk`) serve on `127.0.0.1:0` and say `Needs: net`; they run only in a throwaway container. Two of them also wait for a member to join or leave by asking the room every 10 ms, and say `Needs: net, clock`; their output never depends on time.

| Item | Kind | Cases | About |
|---|---|---|---|
| [realtime.origin_ok](origin-ok/README.md) | function | 21 | same host, trusted origins and patterns; hostile origins refused |
| [realtime.socket](socket/README.md) | function | 11 and 1 matrix | 101, 400, 403; origins × trusted lists × upgrade or not |
| [realtime.Socket](socket-type/README.md) | type | 5 | the session's parameter; made only by `socket` |
| [realtime.Socket.next](socket-next/README.md) | method | 10 | typed messages in; bad and binary ones; `none` when closed |
| [realtime.Socket.send](socket-send/README.md) | method | 9 | typed messages out as JSON text |
| [realtime.Socket.close](socket-close/README.md) | method | 3 | goodbye and the end of the socket |
| [realtime.SocketError](socket-error/README.md) | union | 6 | `Network`, `BadMessage`, `NotText` |
| [realtime.decode](decode/README.md) | function | 20 | a message as an `I`, every refusal |
| [realtime.address_of](address-of/README.md) | function | 7 | the client's address without its port, as a member key |
| [realtime.events](events/README.md) | function | 6 | 200 with `text/event-stream` |
| [realtime.Events](events-type/README.md) | type | 5 | the feed's parameter; made only by `events` |
| [realtime.Events.send](events-send/README.md) | method | 7 | variant names as event names, fields as data |
| [realtime.room.new_room](room-new-room/README.md) | function | 17 | an empty room of at most `most` members |
| [realtime.room.Room](room-room/README.md) | type | 10 | shared by every task |
| [realtime.room.Room.join](room-room-join/README.md) | method | 18 | a member and its inbox; capacity edges; a full room; one key's members capped |
| [realtime.room.Room.send](room-room-send/README.md) | method | 14 and 1 matrix | every member, in order; slow and gone members dropped; many senders on many cores |
| [realtime.room.Room.leave](room-room-leave/README.md) | method | 7 | out of the room, inbox ended; twice is fine |
| [realtime.room.Room.size](room-room-size/README.md) | method | 7 | how many members |
| [realtime.room.Member](room-member/README.md) | type | 6 | an id and an inbox |
| [realtime.room.follow](room-follow/README.md) | function | 7 | a room on an event stream |
| [realtime.room.talk](room-talk/README.md) | function | 9 | a room on a WebSocket |

`realtime.Event` and `realtime.event_of` are `pub`, not `pub(out)`: other packages can't name them, and their behaviour shows through [Events.send](events-send/README.md).

## Open questions

- **The same host with another port.** `origin_ok` compares the origin's host and port with the `host` header. Is `http://chat.example.com:8080` refused for host `chat.example.com`? Is the comparison case-blind (`HTTPS://CHAT.EXAMPLE.COM`)? The README says "the same host" only; cases use an exact match.
- **The event stream's wire form.** The order of the `id:`, `event:` and `data:` lines inside one event, and whether `event: message` is written for a record, are Kavach's, and its spec doesn't fix them. Cases read events line by line, so they hold either way.
- **Unknown JSON fields.** Does `decode` refuse a message with a field `I` doesn't have (`{"Say":{"text":"hi","admin":true}}`), as Rath refuses unknown body fields? No case says, since the docs don't.
- **A slow follower.** How many messages may a `follow` stream lose when its client reads slower than the room sends? The README says the member is dropped and the client reconnects, but a case can't make a client slow on purpose without timing.
- **Invariants and known values.** As in the `ratelimit` group: is a broken `require` of a method (`news.join(capacity: 0)`) refused while compiling, as Kavach 7.7 says of functions? The misuse cases assume it is.
