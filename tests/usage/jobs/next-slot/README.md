# jobs.next_slot

`next_slot(now_ms: Int, every_ms: Int, offset_ms: Int = 0) -> Int`: the first moment after `now_ms` that is `offset_ms` past a multiple of `every_ms`: when a schedule runs next. Requires `every_ms` from 1 to 10^12, `offset_ms` from 0 to under `every_ms`, and `now_ms` from `offset_ms` to 10^15. Its four examples are the contract. Pure: it reads no clock. Documented in [readme jobs](../../../../packages/jobs/README.md) and [schedule.kav](../../../../packages/jobs/src/schedule.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-the-next-second](basic-the-next-second.kav) | basic | positive | 1500 ms, every second: 2000 |
| [forms-offset-named-or-left-out](forms-offset-named-or-left-out.kav) | forms | positive | the offset named, or 0 when left out |
| [inputs-from-durations](inputs-from-durations.kav) | inputs | positive | the period and offset from `Duration`s |
| [nest-the-wait-until-the-next-slot](nest-the-wait-until-the-next-slot.kav) | nest | positive | inside a subtraction: how long until the next slot |
| [chain-two-slots-on](chain-two-slots-on.kav) | chain | positive | its result fed back in gives the slot after |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 8 rows | its examples, exactly on a slot, the smallest and largest values |
| [edges-past-limits.cases.toml](edges-past-limits.cases.toml) | edges | failure, 5 rows | each limit one past, worked out while running |
| [misuse-a-duration-for-the-period](misuse-a-duration-for-the-period.kav) | misuse | negative | the period is whole milliseconds |
| [stages-a-written-period-of-zero](stages-a-written-period-of-zero.kav) | stages | negative | a period of 0 written in the call is a compile error |
| [recipes-the-next-quarter-hour](recipes-the-next-quarter-hour.kav) | recipes | positive | when a quarter-hourly sync runs next |
