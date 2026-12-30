# jobs.Handlers.every

`h.every<E>(kind, every_ms, handler: fn(Job) ! E, offset_ms: Int = 0) -> Handlers`: a schedule. Jobs of `kind` run every `every_ms`, at `offset_ms` past each multiple of it since the Unix epoch (UTC). There is one job per schedule, kept under the key `every:<kind>`, however many workers run; after a run it is due at the next slot, and a run that fails its last try is logged (`ScheduledRunFailed`) and still comes back. Missed slots aren't made up. Requires a kind of 1 to 100 characters, `every_ms` from 1,000 to 31,536,000,000 (a year) and `offset_ms` from 0 to under `every_ms`. Documented in [guide 10](../../../../docs/guide/10-background-jobs.md#jobs-on-a-schedule), [decision 0013](../../../../docs/decisions/0013-background-jobs-on-a-queue-interface.md) and [readme jobs](../../../../packages/jobs/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-due-at-the-next-minute](basic-due-at-the-next-minute.kav) | basic | positive | every minute: its one job is due at the next whole minute |
| n/a | forms | | one way to write it: a method; `offset_ms` named or left out is in inputs |
| [inputs-an-offset-for-two-in-the-morning](inputs-an-offset-for-two-in-the-morning.kav) | inputs | positive | daily, 2 h past midnight UTC |
| [chain-then-kinds](chain-then-kinds.kav) | chain | positive | `every` chained with `on`, then `kinds()` |
| [mix-runs-and-comes-back](mix-runs-and-comes-back.kav) | mix | positive | the run finishes, and the same job is due at the next slot |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 4 rows | the shortest and longest period, and the largest offset |
| [edges-past-limits.cases.toml](edges-past-limits.cases.toml) | edges | failure, 5 rows | each limit one past, worked out while running |
| [misuse-a-typed-handler](misuse-a-typed-handler.kav) | misuse | negative | a scheduled handler takes the `Job` alone |
| [fails-the-last-try-fails](fails-the-last-try-fails.kav) | fails | positive | a run that fails its last try isn't buried: the schedule goes on |
| [stages-a-written-period-too-short](stages-a-written-period-too-short.kav) | stages | negative | 999 ms written in the code always breaks the `require`: a compile error |
| [recipes-a-nightly-cleanup](recipes-a-nightly-cleanup.kav) | recipes | positive | a cleanup at 03:00 UTC each night |
