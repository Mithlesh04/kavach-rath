# jobs.Cron

`pub(out) type Cron`: a cron expression, checked when the program is compiled. Its text field is private, so outside the jobs package a `Cron` comes only from a [`cron"…"`](../cron/README.md) literal (Kavach spec 10.15). The folder is `cron-type` because the literal `jobs.cron` has the folder `cron`. Documented in [schedule.kav](../../../../packages/jobs/src/schedule.kav) and [guide 10](../../../../docs/guide/10-background-jobs.md#jobs-on-a-schedule).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-parameter-of-type-cron](basic-a-parameter-of-type-cron.kav) | basic | positive | a function takes a `Cron` and makes a schedule with it |
| [forms-only-from-the-literal](forms-only-from-the-literal.kav) | forms | positive | made by the literal, with its type written or inferred |
| n/a | layout | | made by the tool from other cases |
| [types-in-a-record](types-in-a-record.kav) | types | positive | a record of job settings holds a `Cron` |
| n/a | edges | | a `Cron` has no values to vary: the literal's edges are in [cron](../cron/README.md) |
| [misuse-made-by-name](misuse-made-by-name.kav) | misuse | negative | `Cron(text: …)` is refused: its field is private |
| [misuse-text-where-a-cron-goes](misuse-text-where-a-cron-goes.kav) | misuse | negative | a `String` is not a `Cron` |
