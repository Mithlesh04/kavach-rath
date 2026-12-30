# jobs.Queue.buried

`queue.buried(most) -> [Buried] ! JobError`: up to `most` buried jobs, oldest first, each with why it was given up. For people looking after jobs, behind routes only operators may use. Cases run it on a memory queue. Documented in [decision 0013](../../../../docs/decisions/0013-background-jobs-on-a-queue-interface.md) and [guide 10](../../../../docs/guide/10-background-jobs.md#buried-jobs).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-each-with-why](basic-each-with-why.kav) | basic | positive | the buried job, its id and why |
| n/a | forms | | one way to write it: a method with one argument |
| [inputs-most-from-a-setting](inputs-most-from-a-setting.kav) | inputs | positive | `most` read from a setting |
| [nest-the-first-ones-id](nest-the-first-ones-id.kav) | nest | positive | `buried(1)[0].job.id` in one expression |
| [chain-list-then-revive](chain-list-then-revive.kav) | chain | positive | the oldest buried job is revived |
| [edges-most.cases.toml](edges-most.cases.toml) | edges | positive, 4 rows | `most` of 1, 2, 3 and 100 with three buried, oldest first |
| [edges-none-buried](edges-none-buried.kav) | edges | positive | a queue with nothing buried gives an empty list |
| [misuse-no-limit](misuse-no-limit.kav) | misuse | negative | `most` must be given |
| [fails.cases.toml](fails.cases.toml) | fails | failure, 2 rows | `most` below 1 is refused with `JobError.Invalid` |
| n/a | places | | covered through [jobs.revive](../revive/README.md), which is called from a handler |
