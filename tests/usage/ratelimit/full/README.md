# ratelimit.full

`full(limit: Limit, now_ms: Int) -> Bucket`: a full bucket at `now_ms`, holding the whole burst. It `require`s `now_ms` from 0 to [`latest`](../latest/README.md); its `example` says a burst of 5 gives 5,000 thousandths ([package README](../../../../packages/ratelimit/README.md)).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-full-bucket](basic-a-full-bucket.kav) | basic | positive | the contract's example |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 4 rows | the moment as a literal, a variable, an expression, a call |
| [nest-inside-take](nest-inside-take.kav) | nest | positive | inside `take`'s arguments |
| [chain-whole-tokens](chain-whole-tokens.kav) | chain | positive | its `milli` read off the result |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 3 rows | a burst of one, the largest burst, at `latest` |
| [edges-past.cases.toml](edges-past.cases.toml) | edges | failure, 2 rows | one moment before 1970 or past `latest` panics |
| [misuse-negative-moment](misuse-negative-moment.kav) | misuse | negative | a known negative moment is refused while compiling |
| [misuse-missing-moment](misuse-missing-moment.kav) | misuse | negative | the moment is needed |
| n/a | fails | | pure, with no error type: a broken `require` is the panic of `edges-past` |
| n/a | attack | | the limit is enforced by [take](../take/README.md) |
