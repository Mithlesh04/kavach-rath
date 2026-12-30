# realtime.Socket

`Socket<I, O>`: a WebSocket whose messages are `I` coming in and `O` going out. Its one field is private, so a program never makes one: [`realtime.socket`](../socket/README.md) hands one to the session. Its methods are [`next`](../socket-next/README.md), [`send`](../socket-send/README.md) and [`close`](../socket-close/README.md) ([package README](../../../../packages/realtime/README.md)). The folder is `socket-type`, since the function `realtime.socket` has the folder `socket` ([format](../../format.md#where-a-case-goes)).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-session-parameter](basic-a-session-parameter.kav) | basic | positive | a session takes a `Socket<ChatIn, ChatOut>` |
| [forms.cases.toml](forms.cases.toml) | forms | positive, 3 rows | imported, qualified, a lambda's worked-out type |
| n/a | edges | | a type with no values of its own: the message types' edges are in [socket-next](../socket-next/README.md) and [socket-send](../socket-send/README.md) |
| [misuse-made-by-hand](misuse-made-by-hand.kav) | misuse | negative | its field is private |
| n/a | attack | | the origin check is [socket](../socket/README.md)'s |
