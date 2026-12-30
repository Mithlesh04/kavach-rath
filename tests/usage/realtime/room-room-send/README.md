# realtime.room.Room.send

`Room<O>.send(message: O) -> Int`: sends `message` to every member, never waiting, and gives how many got it. A member whose inbox is full (too slow) or whose task ended (gone) is dropped and its inbox ends. One slow client never holds up the others ([package README](../../../../packages/realtime/README.md#rooms-realtimeroom), [src/room.test.kav](../../../../packages/realtime/src/room.test.kav)).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-every-member-gets-it](basic-every-member-gets-it.kav) | basic | positive | two members, one message |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 4 rows | a literal, a variable, a call, a worked-out field |
| [nest-reached-in-text](nest-reached-in-text.kav) | nest | positive | its count inside a template |
| [places-tasks-sending.matrix.toml](places-tasks-sending.matrix.toml) | places | positive, matrix (3-wise, every core count, 5 repeats) | senders × messages × members × inboxes roomy or one short × task kind |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 4 rows | an empty room, a member gone, one of two gone, three members |
| [edges-in-the-order-sent](edges-in-the-order-sent.kav) | edges | positive | every member, in order |
| [edges-a-slow-member-is-dropped](edges-a-slow-member-is-dropped.kav) | edges | positive | a full inbox drops its member, not the others |
| [edges-a-gone-member-is-dropped](edges-a-gone-member-is-dropped.kav) | edges | positive | a member whose task ended is dropped |
| [misuse-wrong-message-type](misuse-wrong-message-type.kav) | misuse | negative | another type than the room's |
| n/a | fails | | it never fails: a member that can't take a message is dropped |
| n/a | attack | | a slow or gone client is the edges above; rooms take no outside input |
