# jobs.schedule.problems

`schedule.problems(text: String) -> [LiteralProblem]`: the problems in a cron expression: the checker of the `cron"…"` literal, which runs when the program is compiled. Called while running, it checks text that can't be a literal, such as a schedule an operator typed. An empty list means the text is a cron expression that runs. Its examples are the contract. Documented in [schedule.kav](../../../../packages/jobs/src/schedule.kav), [guide 10](../../../../docs/guide/10-background-jobs.md#jobs-on-a-schedule) and Kavach spec 10.15.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-good-expression](basic-a-good-expression.kav) | basic | positive | weekday mornings have no problems |
| n/a | forms | | one way to write it: a function of the module with one argument |
| [inputs-text-from-a-setting](inputs-text-from-a-setting.kav) | inputs | positive | the text read with config |
| [nest-the-first-message](nest-the-first-message.kav) | nest | positive | the first problem's message in an interpolation |
| [chain-the-messages](chain-the-messages.kav) | chain | positive | mapped to their messages |
| [mix.matrix.toml](mix.matrix.toml) | mix | full matrix | each field in each form, good and bad |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 6 rows | the contract's examples: three good, three with their messages |
| [edges-where-the-problem-is](edges-where-the-problem-is.kav) | edges | positive | the problem points at the field that is wrong |
| [misuse-a-cron-given](misuse-a-cron-given.kav) | misuse | negative | it reads text, not a `Cron` |
| n/a | fails | | it never fails: what is wrong comes back as problems |
| [recipes-check-before-saving](recipes-check-before-saving.kav) | recipes | positive | an admin form refuses a schedule with a problem before saving it |
