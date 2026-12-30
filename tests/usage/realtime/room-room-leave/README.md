# realtime.room.Room.leave

`Room<O>.leave(id: Int)`: takes member `id` out of the room and ends its inbox. Leaving twice is fine ([package README](../../../../packages/realtime/README.md#rooms-realtimeroom), [src/room.test.kav](../../../../packages/realtime/src/room.test.kav)).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-member-leaves](basic-a-member-leaves.kav) | basic | positive | its inbox ends, the other member still gets it |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 3 rows | the member's field, a variable, a call |
| n/a | nest, chain | | it gives no value |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 2 rows | twice for one member; every member |
| [misuse-member-for-its-id](misuse-member-for-its-id.kav) | misuse | negative | the member instead of its id |
| n/a | fails | | it can't fail |
| n/a | attack | | it takes no outside input |
