# realtime.room.new_room

`new_room<O>(most: Int = 10_000) -> Room<O>`: an empty room of at most `most` members, shared by every task and core. It `require`s `most` from 1 to 1,000,000. A full room drops its oldest member to let a new one in ([package README](../../../../packages/realtime/README.md#rooms-realtimeroom), [src/room.kav](../../../../packages/realtime/src/room.kav)).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-an-empty-room](basic-an-empty-room.kav) | basic | positive | an empty room |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 4 rows | `most` left out, a literal, a variable, an expression |
| [chain-size-of-a-new-room](chain-size-of-a-new-room.kav) | chain | positive | `.size()` on the result |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 6 rows | one seat and two, under, at and past; the largest room |
| [edges-past.cases.toml](edges-past.cases.toml) | edges | failure, 3 rows | 0, negative, one past the largest |
| [misuse-no-seats](misuse-no-seats.kav) | misuse | negative | a known 0 is refused while compiling |
| [misuse-most-as-text](misuse-most-as-text.kav) | misuse | negative | text where a number goes |
| n/a | fails | | it can't fail |
| n/a | attack | | it takes no outside input |
