# jobs.cron

`pub(out) literal cron: Cron check problems`: the `cron"…"` literal (Kavach spec 10.15). Its text is read when the program is compiled, so a mistake, or a date that never comes, is a compile error (code `literal`). Five fields, minute (0-59), hour (0-23), day (1-31), month (1-12 or `JAN`-`DEC`) and weekday (0-7, Sunday is 0 and 7, or `SUN`-`SAT`); each `*`, a number, a range `1-5`, a step `*/15` or `1-30/2` or `a/n`, or a list of them with commas; or `@hourly`, `@daily` (`@midnight`), `@weekly`, `@monthly`, `@yearly` (`@annually`). A day must match both the day and the weekday fields, except when both are given without `*`: then either. Text known only while running can't make a `Cron`; [schedule.problems](../schedule-problems/README.md) reads it instead. Documented in [guide 10](../../../../docs/guide/10-background-jobs.md#jobs-on-a-schedule), [decision 0013](../../../../docs/decisions/0013-background-jobs-on-a-queue-interface.md) and [schedule.kav](../../../../packages/jobs/src/schedule.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-weekday-mornings](basic-weekday-mornings.kav) | basic | positive | `cron"0 9 * * MON-FRI"` given to a schedule |
| [forms.cases.toml](forms.cases.toml) | forms | positive, 3 rows | brought in with `use`, through the package, and in backticks |
| [forms.matrix.toml](forms.matrix.toml) | forms | full matrix | each field written in each form it allows |
| [forms-macros.cases.toml](forms-macros.cases.toml) | forms | positive, 7 rows | every `@` macro |
| n/a | layout | | the text of a literal is data: spaces inside it are in [edges.cases.toml](edges.cases.toml) |
| [places-a-module-constant](places-a-module-constant.kav) | places | positive | kept in a module constant of type `Cron` |
| [places-in-a-list](places-in-a-list.kav) | places | positive | several literals in a list, each checked |
| [nest-inside-a-helpers-arguments](nest-inside-a-helpers-arguments.kav) | nest | positive | written inside a helper call inside an interpolation |
| n/a | chain | | a `Cron` has no methods: it is only given to `cron` |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 8 rows | the largest values, February 29, both day fields given, extra spaces |
| [misuse.cases.toml](misuse.cases.toml) | misuse | negative, 16 rows | values past their range, wrong field counts, bad steps and ranges, dates that never come |
| [misuse-the-tag-not-brought-in](misuse-the-tag-not-brought-in.kav) | misuse | negative | `cron` written alone without `use jobs.{cron}` is unknown |
| [misuse-a-parameter-in-backticks](misuse-a-parameter-in-backticks.kav) | misuse | negative | the tag takes no `{…}` parameters |
| [stages-a-bad-literal-in-a-function-never-called](stages-a-bad-literal-in-a-function-never-called.kav) | stages | negative | refused when compiling, even where it never runs |
| [stages-the-same-text-while-running](stages-the-same-text-while-running.kav) | stages | positive | the same text known only while running is no `Cron`: `schedule.problems` says what is wrong |
| [recipes-the-schedules-of-a-shop](recipes-the-schedules-of-a-shop.kav) | recipes | positive | a shop's nightly, weekly and month-end jobs |
