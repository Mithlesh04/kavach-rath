# jobs.schedule.every

`schedule.every(every_ms: Int, offset_ms: Int) -> Schedule`: a schedule every `every_ms`, `offset_ms` past each multiple of it since the Unix epoch. Requires `every_ms` from 1,000 to 31,536,000,000 (a year) and `offset_ms` from 0 to under `every_ms`. Most code writes [`Handlers.every`](../handlers-every/README.md), which makes one. Documented in [schedule.kav](../../../../packages/jobs/src/schedule.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-an-every-schedule](basic-an-every-schedule.kav) | basic | positive | it gives the `Every` variant |
| n/a | forms | | one way to write it: both arguments, in order or named |
| [inputs-named-arguments](inputs-named-arguments.kav) | inputs | positive | the period and offset named, from `Duration`s |
| [nest-in-a-match](nest-in-a-match.kav) | nest | positive | called as the value a `match` looks at |
| n/a | chain | | a `Schedule` has no methods |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 3 rows | the shortest and longest period, the largest offset |
| [edges-past-limits.cases.toml](edges-past-limits.cases.toml) | edges | failure, 4 rows | each limit one past, worked out while running |
| [misuse-the-offset-left-out](misuse-the-offset-left-out.kav) | misuse | negative | the offset has no default here |
| [stages-a-written-period-too-short](stages-a-written-period-too-short.kav) | stages | negative | 999 ms written in the call is a compile error |
