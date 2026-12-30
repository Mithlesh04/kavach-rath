# ratelimit.Bucket

`Bucket { milli: Int, at_ms: Int }`: a client's bucket, its tokens in thousandths and the moment it was last filled. Its invariant keeps `at_ms` from 0 to [`latest`](../latest/README.md). It is a plain record, so it can live in memory, in Redis or in a database row ([package README](../../../../packages/ratelimit/README.md)).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-five-tokens](basic-five-tokens.kav) | basic | positive | 5,000 thousandths are five tokens |
| [forms.cases.toml](forms.cases.toml) | forms | positive, 4 rows | literal, imported, `ratelimit.full`, `with` |
| n/a | layout | | made by the tool from other cases |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 3 rows | empty, at `latest`, one before it |
| [edges-past.cases.toml](edges-past.cases.toml) | edges | failure, 2 rows | before 1970 and past `latest` panic |
| [misuse-missing-at](misuse-missing-at.kav) | misuse | negative | `at_ms` has no default |
| [misuse-fraction-of-a-token](misuse-fraction-of-a-token.kav) | misuse | negative | a `Float` where thousandths go |
| [recipes-kept-as-json](recipes-kept-as-json.kav) | recipes | positive | saved as JSON, read back, taken from |
| n/a | attack | | a record; limits are enforced by [take](../take/README.md) |
