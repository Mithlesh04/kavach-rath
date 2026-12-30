# jobs.schedule.next

`schedule.next(text: String, now_ms: Int, zone: Zone? = none) -> Int`: the first moment after `now_ms`, on the clocks of `zone` (UTC when none), that the cron expression `text` matches. A time the clocks skip moves later by the gap; a time they repeat is its earlier moment, as `Zone.moment` does (Kavach spec 14.4). Requires `text` without problems and `now_ms` from 0 to the end of the year 9999. Its examples are the contract; the package's tests add zones and daylight saving. Pure: it reads no clock. Documented in [schedule.kav](../../../../packages/jobs/src/schedule.kav), [guide 10](../../../../docs/guide/10-background-jobs.md#jobs-on-a-schedule) and [decision 0013](../../../../docs/decisions/0013-background-jobs-on-a-queue-interface.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-three-in-the-morning](basic-three-in-the-morning.kav) | basic | positive | `0 3 * * *` after the moment 0 is 03:00 on 1970-01-01 |
| [forms-zone-named-or-left-out](forms-zone-named-or-left-out.kav) | forms | positive | UTC without a zone; India's clocks with one |
| [inputs-text-and-moment-from-variables](inputs-text-and-moment-from-variables.kav) | inputs | positive | the text from a list, the moment from a `Date` |
| [nest-as-a-date](nest-as-a-date.kav) | nest | positive | its result read as a UTC date and time |
| [chain-the-run-after-next](chain-the-run-after-next.kav) | chain | positive | fed back in, it gives the run after |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 9 rows | every example of its contract |
| [edges-zones.cases.toml](edges-zones.cases.toml) | edges | positive, 3 rows | India, and New York's skipped and repeated hours |
| [edges-past-limits.cases.toml](edges-past-limits.cases.toml) | edges | failure, 2 rows | a moment before 1970 or after 9999, worked out while running |
| [misuse-a-cron-for-the-text](misuse-a-cron-for-the-text.kav) | misuse | negative | it takes the text, not a `Cron` |
| [fails-text-with-problems](fails-text-with-problems.kav) | fails | failure | text with a problem, known only while running, breaks its `require` |
| [stages-a-written-moment-before-1970](stages-a-written-moment-before-1970.kav) | stages | negative | a moment of -1 written in the call is a compile error |
| [recipes-when-the-report-runs-next](recipes-when-the-report-runs-next.kav) | recipes | positive | a status page shows the next weekday report |
