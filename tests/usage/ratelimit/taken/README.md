# ratelimit.Taken

`Taken { bucket: Bucket, allowed: Bool, remaining: Int, retry_after_ms: Int }`: what taking one token gave. The bucket after, whether the request may go ahead, the whole tokens left, and when to try again (0 when allowed). Its invariant keeps `retry_after_ms` from 0 to 86,400,000,000 ([src/lib.kav](../../../../packages/ratelimit/src/lib.kav)). Note: the name is the package's; the channel result `Taken.Item` of Kavach's prelude is a different type, so cases write `ratelimit.Taken`.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-the-first-request](basic-the-first-request.kav) | basic | positive | allowed, 19 left, no wait |
| [forms.cases.toml](forms.cases.toml) | forms | positive, 3 rows | by `take`, literal, `with` |
| n/a | layout | | made by the tool from other cases |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 4 rows | no wait, the longest wait, one under it, many tokens |
| [edges-past.cases.toml](edges-past.cases.toml) | edges | failure, 2 rows | a negative wait and one past the longest panic |
| [misuse-taken-as-a-bool](misuse-taken-as-a-bool.kav) | misuse | negative | `if taken` instead of `if taken.allowed` |
| [misuse-missing-remaining](misuse-missing-remaining.kav) | misuse | negative | every field is needed |
| n/a | attack | | a record; the limit is enforced by [take](../take/README.md) |
