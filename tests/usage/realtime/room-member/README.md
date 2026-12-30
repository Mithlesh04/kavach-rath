# realtime.room.Member

`Member<O> { id: Int, inbox: Receiver<O> }`: a member's end of a room, its id and the messages sent to it. [`Room.join`](../room-room-join/README.md) gives one; its fields are `pub`, so one can be made by hand from a channel. Each member reads its own inbox on its own task ([package README](../../../../packages/realtime/README.md#rooms-realtimeroom)).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-id-and-inbox](basic-id-and-inbox.kav) | basic | positive | an id and a message |
| [forms.cases.toml](forms.cases.toml) | forms | positive, 2 rows | from `join`, by hand from a channel |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 2 rows | the inbox ends after leaving, and when a full room lets another in |
| [misuse-change-its-id](misuse-change-its-id.kav) | misuse | negative | a `const` member can't change |
| n/a | attack | | it takes no outside input |
