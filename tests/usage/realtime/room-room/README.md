# realtime.room.Room

`Room<O>`: a group of members that each get every message sent to the room. It is shared by every task and core; its fields are private, so [`new_room`](../room-new-room/README.md) makes it. Its methods are [`join`](../room-room-join/README.md), [`send`](../room-room-send/README.md), [`leave`](../room-room-leave/README.md) and [`size`](../room-room-size/README.md). Rooms live in one process ([package README](../../../../packages/realtime/README.md#rooms-realtimeroom)).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-shared-with-a-task](basic-shared-with-a-task.kav) | basic | positive | a task sends, a member in main gets it |
| [forms.cases.toml](forms.cases.toml) | forms | positive, 3 rows | `new_room`, with a size, from an app's function |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 5 rows | rooms of `Int`, `String`, empty text, `Bool`, a list |
| [misuse-made-by-hand](misuse-made-by-hand.kav) | misuse | negative | its fields are private |
| n/a | attack | | a room takes no outside input; a slow client can't hold it up ([room-send](../room-room-send/README.md)) |
