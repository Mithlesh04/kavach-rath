# realtime.room.Room.join

`Room<O>.join(capacity: Int = 64, key: String = "") -> Member<O>`: a new member, with its `id` and its `inbox`, a channel of up to `capacity` messages. It `require`s `capacity` from 1 to 65,536. A full room makes space by dropping its oldest member. A room keeps at most `per_key` members with one `key` (the user's id, or `realtime.address_of(r)`): one more drops that key's own oldest member, never someone else's. A member whose inbox is full when a message is sent is dropped, and its inbox ends after the messages it holds ([package README](../../../../packages/realtime/README.md#rooms-realtimeroom), [src/room.test.kav](../../../../packages/realtime/src/room.test.kav)).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-member-joins](basic-a-member-joins.kav) | basic | positive | a member, a message |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 4 rows | `capacity` left out, a literal, a variable, an expression |
| [chain-join-then-inbox](chain-join-then-inbox.kav) | chain | positive | `.inbox` read off the result |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 5 rows | one under, at and past the capacity; capacity one; the largest |
| [edges-past.cases.toml](edges-past.cases.toml) | edges | failure, 3 rows | 0, negative, one past the largest |
| [edges-a-full-room-drops-the-oldest](edges-a-full-room-drops-the-oldest.kav) | edges | positive | the oldest member goes |
| [edges-each-member-its-own-id](edges-each-member-its-own-id.kav) | edges | positive | ids differ |
| [misuse-no-capacity](misuse-no-capacity.kav) | misuse | negative | a known 0 is refused while compiling |
| n/a | fails | | it can't fail |
| [attack-one-key-drops-only-its-own](attack-one-key-drops-only-its-own.kav) | attack | positive | Many connections under one key drop only that key's own oldest member |
