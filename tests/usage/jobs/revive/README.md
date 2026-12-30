# jobs.revive

`revive(queue: Queue, id: String) -> Bool ! JobError uses Net, Clock`: tries buried job `id` again now, with all its tries (once its cause is fixed); `false` when no buried job has that id. Requires an id of 1 to 200 characters. Put it behind routes only operators may use. Documented in [guide 10](../../../../docs/guide/10-background-jobs.md#buried-jobs), [readme jobs](../../../../packages/jobs/README.md) and [decision 0013](../../../../docs/decisions/0013-background-jobs-on-a-queue-interface.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-buried-job-runs-again](basic-a-buried-job-runs-again.kav) | basic | positive | true, and the job is due now with all its tries |
| n/a | forms | | one way to write it: a function with two arguments |
| [inputs-the-id-from-buried](inputs-the-id-from-buried.kav) | inputs | positive | the id read from `queue.buried`, as the guide does |
| [nest-in-an-if](nest-in-an-if.kav) | nest | positive | its answer decides what to say |
| [chain-revived-then-run](chain-revived-then-run.kav) | chain | positive | once revived, the next `step` runs it |
| [places-in-an-operators-handler](places-in-an-operators-handler.kav) | places | positive | an operator's route revives a job and answers 404 for an unknown one |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 3 rows | an id no job has, a waiting job, a job revived already |
| [edges-past-limits.cases.toml](edges-past-limits.cases.toml) | edges | failure, 2 rows | an empty id and one of 201 characters break the `require` |
| [misuse-the-answer-ignored](misuse-the-answer-ignored.kav) | misuse | negative | it can fail: a bare call is refused |
| n/a | fails | | a memory queue never fails; `false` is an answer |
| [recipes-revive-after-a-fix](recipes-revive-after-a-fix.kav) | recipes | positive | jobs buried while a service was down are revived once it is back |
