# realtime.room.follow

`follow<O>(room: Room<O>, out: Events<O>, capacity: Int = 64) ! NetError uses Net`: joins `room` and sends each of its messages on the event stream `out`, until the room drops the member or the client goes away. It `require`s `capacity` from 1 to 65,536 ([package README](../../../../packages/realtime/README.md#rooms-realtimeroom)).

The cases that run serve a stream on `127.0.0.1:0` and read it whole with `http.get`. To end the stream they use a room of one seat: a last `join` drops the follower, which ends its stream, as the README says a dropped member's stream closes. They wait for the follower to join by asking the room's size every 10 ms, so they say `Needs: net, clock`; the output doesn't depend on the time.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-stream-follows-the-room](basic-a-stream-follows-the-room.kav) | basic | positive | two messages, then the stream ends |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 4 rows | `capacity` left out, exactly the messages, a variable, the largest |
| n/a | nest, chain | | it gives no value |
| n/a | edges | | the capacity edges are `inputs` rows; one past is `misuse` (known) or a panic (Kavach 7.4); a member dropped while slow needs a client slower than the sender, which no case can fix |
| [misuse-no-capacity](misuse-no-capacity.kav) | misuse | negative | a known 0 is refused while compiling |
| [misuse-pub-fn-without-net](misuse-pub-fn-without-net.kav) | misuse | negative | a `pub fn` must list `Net` |
| n/a | fails | | a client gone midway can't be made without breaking a connection from outside the program |
| n/a | attack | | it sends the room's own messages |
