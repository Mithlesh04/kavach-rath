# ratelimit.latest

`pub(out) const latest = 253_402_300_799_999`: the last moment buckets handle, the end of the year 9999 in milliseconds since 1970. Every `now_ms` and `at_ms` in the package is bounded by it ([src/lib.kav](../../../../packages/ratelimit/src/lib.kav)).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-the-last-moment](basic-the-last-moment.kav) | basic | positive | its value |
| [forms.cases.toml](forms.cases.toml) | forms | positive, 2 rows | qualified and imported |
| [edges-a-bucket-at-latest](edges-a-bucket-at-latest.kav) | edges | positive | `full` and `take` at `latest` |
| [nest-past-the-last-moment](nest-past-the-last-moment.kav) | nest | positive | inside a comparison |
| [places-in-a-require](places-in-a-require.kav) | places | positive | in an app's own `require` |
| [misuse-assign-latest](misuse-assign-latest.kav) | misuse | negative | a constant can't be assigned |
| n/a | attack | | a number; one past it is refused by the contracts of [full](../full/edges-past.cases.toml) and [refill](../refill/edges-past.cases.toml) |
