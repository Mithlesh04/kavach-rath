# jobs.add

`add<T>(queue: Queue, kind, value: T, after_ms: Int = 0, key: String = "", priority: Int = 0) -> String ! JobError uses Net, Clock`: adds a job of `kind` with `value` as its payload (as JSON), due `after_ms` from now, and gives its id. Of the jobs due, a higher `priority` runs first. With a `key`, it adds nothing while a job with that key is kept, and gives that job's id. Requires a kind of 1 to 100 characters, `after_ms` from 0 to a year, a key of at most 200 characters and a priority from -1000 to 1000. Documented in [readme jobs](../../../../packages/jobs/README.md), [guide 10](../../../../docs/guide/10-background-jobs.md) and [decision 0013](../../../../docs/decisions/0013-background-jobs-on-a-queue-interface.md). Cases that read the clock freeze it in a `test`.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-receipt-job](basic-a-receipt-job.kav) | basic | positive | the payload is the value as JSON, due now |
| [forms-named-options](forms-named-options.kav) | forms | positive | `after_ms`, `key` and `priority` named, in any order, or left out |
| [inputs-a-delay-from-a-duration](inputs-a-delay-from-a-duration.kav) | inputs | positive | `after_ms` from a `Duration`'s `ms`, the key from interpolation |
| [types.cases.toml](types.cases.toml) | types | positive, 7 rows | records, numbers, text, lists, unions and optionals as payloads |
| [chain-added-then-run](chain-added-then-run.kav) | chain | positive | the job is run by `step` and finished |
| [places-in-a-handler](places-in-a-handler.kav) | places | positive | a request handler adds a job and answers 202 |
| [places-in-a-task](places-in-a-task.kav) | places | positive | a spawned task adds a job |
| [places-in-main](places-in-main.kav) | places | positive | `main` adds a job at start |
| [mix-priorities-in-a-loop](mix-priorities-in-a-loop.kav) | mix | positive | a loop adds mail of several priorities; the highest runs first |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 6 rows | each option at its smallest and largest |
| [edges-past-limits.cases.toml](edges-past-limits.cases.toml) | edges | failure, 7 rows | each limit one past, worked out while running |
| [edges-a-secret-field-stays-out-of-the-queue](edges-a-secret-field-stays-out-of-the-queue.kav) | edges | positive | a `secret` field is written `"<secret>"` in the payload |
| [misuse-the-kind-left-out](misuse-the-kind-left-out.kav) | misuse | negative | the kind comes before the value |
| [misuse-a-duration-for-after](misuse-a-duration-for-after.kav) | misuse | negative | `after_ms` is whole milliseconds |
| [stages-a-written-priority-too-high](stages-a-written-priority-too-high.kav) | stages | negative | priority 5000 written in the call is a compile error; worked out while running it panics (edges-past-limits) |
| [recipes-a-receipt-once-per-order](recipes-a-receipt-once-per-order.kav) | recipes | positive | one receipt per order, however many requests ask |
