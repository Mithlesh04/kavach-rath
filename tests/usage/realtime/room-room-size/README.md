# realtime.room.Room.size

`Room<O>.size() -> Int`: how many members the room has ([package README](../../../../packages/realtime/README.md#rooms-realtimeroom)).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-counts-members](basic-counts-members.kav) | basic | positive | two members |
| n/a | inputs | | it takes no arguments |
| [nest-in-a-condition](nest-in-a-condition.kav) | nest | positive | inside an `if` |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 4 rows | empty, after leaving, a full room, a slow member dropped |
| [misuse-size-with-an-argument](misuse-size-with-an-argument.kav) | misuse | negative | it takes no arguments |
| n/a | fails | | it can't fail |
| n/a | attack | | it takes no input |
