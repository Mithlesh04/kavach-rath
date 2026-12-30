# jobs.Handlers.cron

`h.cron<E>(kind, when: Cron, handler: fn(Job) ! E, zone: Zone? = none) -> Handlers`: a schedule by a cron expression. Jobs of `kind` run whenever `when` matches the clocks of `zone`, UTC when none. As with `every`, there is one job per schedule however many workers run. A time the clocks skip runs that much later; a time they repeat runs once, the first time. Requires a kind of 1 to 100 characters. `when` is a [`cron"…"`](../cron/README.md) literal, checked when the program is compiled. Documented in [guide 10](../../../../docs/guide/10-background-jobs.md#jobs-on-a-schedule), [decision 0013](../../../../docs/decisions/0013-background-jobs-on-a-queue-interface.md) and [readme jobs](../../../../packages/jobs/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-every-five-minutes](basic-every-five-minutes.kav) | basic | positive | `*/5 * * * *`: one job, due at the next five minutes |
| [forms-with-and-without-a-zone](forms-with-and-without-a-zone.kav) | forms | positive | UTC when no zone; India's clocks with one |
| [inputs-the-literal-from-a-constant](inputs-the-literal-from-a-constant.kav) | inputs | positive | the `Cron` kept in a module constant |
| [chain-on-cron-and-every](chain-on-cron-and-every.kav) | chain | positive | the guide's chain of three kinds |
| [mix-after-a-run-the-next-match](mix-after-a-run-the-next-match.kav) | mix | positive | after a run, the one job is due at the next match |
| [edges-the-first-match-is-after-now](edges-the-first-match-is-after-now.kav) | edges | positive | planned exactly at a match, the job is due at the next one |
| [edges-an-empty-kind](edges-an-empty-kind.kav) | edges | failure | an empty kind worked out while running breaks the `require` |
| [misuse-text-for-the-expression](misuse-text-for-the-expression.kav) | misuse | negative | a `String` is not a `Cron`: only the literal makes one |
| [misuse-the-zone-as-text](misuse-the-zone-as-text.kav) | misuse | negative | the zone is a `Zone`, from `time.zone` |
| [recipes-a-report-on-weekdays-in-india](recipes-a-report-on-weekdays-in-india.kav) | recipes | positive | 09:00 on weekdays, on India's clocks |
