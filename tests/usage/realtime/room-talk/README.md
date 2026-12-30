# realtime.room.talk

`talk<I, O>(room: Room<O>, ws: Socket<I, O>, each: fn(I) ! NetError, capacity: Int = 64) ! NetError uses Net`: joins `room` with the WebSocket `ws` until the client closes or goes away. Every message sent to the room goes out on `ws`; `each` gets every message the client sends. A message that isn't an `I` is skipped. When the room drops the member, the socket is closed and the client reconnects. It `require`s `capacity` from 1 to 65,536 ([package README](../../../../packages/realtime/README.md#rooms-realtimeroom), [src/room.test.kav](../../../../packages/realtime/src/room.test.kav)).

The cases that run serve a socket on `127.0.0.1:0`, so they say `Needs: net`. A client knows it has joined when it hears its own words back.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-everyone-hears](basic-everyone-hears.kav) | basic | positive | two clients hear each other |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 4 rows | `each` as a lambda or a variable; capacity left out, one, the largest |
| n/a | nest, chain | | it gives no value |
| [edges-a-message-of-another-shape-is-skipped](edges-a-message-of-another-shape-is-skipped.kav) | edges | positive | a wrong message and a binary one are skipped |
| [edges-a-closed-client-leaves](edges-a-closed-client-leaves.kav) | edges | positive | a closed client's member leaves (`Needs: net, clock`) |
| [misuse-each-of-another-type](misuse-each-of-another-type.kav) | misuse | negative | `each` must take the incoming type |
| [misuse-no-capacity](misuse-no-capacity.kav) | misuse | negative | a known 0 is refused while compiling |
| n/a | fails | | a network failure can't be made without breaking a connection from outside the program |
| n/a | attack | | hostile messages are skipped, as `edges` shows; the origin check is [socket](../socket/README.md)'s |
