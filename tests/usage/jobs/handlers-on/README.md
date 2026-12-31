# jobs.Handlers.on

`h.on<T, E>(kind, handler: fn(T, Job) ! E, at_once: Int? = none) -> Handlers`: adds the handler for jobs of `kind`, whose payloads are `T`s as JSON. A payload that isn't a `T` is buried at once, as trying again can't help; an error from the handler is tried again. With `at_once`, no more than that many jobs of `kind` run at the same time, on all workers together. Requires a kind of 1 to 100 characters and `at_once` from 1 to 10,000. Documented in [readme jobs](../../../../packages/jobs/README.md), [guide 10](../../../../docs/guide/10-background-jobs.md#which-job-runs-first-and-how-many-at-once) and [decision 0013](../../../../docs/decisions/0013-background-jobs-on-a-queue-interface.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-the-handler-gets-the-payload](basic-the-handler-gets-the-payload.kav) | basic | positive | the payload arrives as the handler's type |
| [forms-a-lambda-a-function-and-a-method](forms-a-lambda-a-function-and-a-method.kav) | forms | positive | the handler as a named function, a lambda, and a call of a method of the app's state |
| [inputs-kind-and-limit-from-constants](inputs-kind-and-limit-from-constants.kav) | inputs | positive | the kind and `at_once` from module constants |
| [chain-two-kinds](chain-two-kinds.kav) | chain | positive | `on` after `on`, then `kinds()` |
| [mix-at-once-with-a-worker](mix-at-once-with-a-worker.kav) | mix | positive | `at_once: 1` lets one of three run in a round |
| [edges-kind-length.cases.toml](edges-kind-length.cases.toml) | edges | positive, 3 rows | a kind of 1, 100 characters, and in Japanese |
| [edges-at-once.cases.toml](edges-at-once.cases.toml) | edges | positive, 3 rows | `at_once` of 1, 10,000, and left out |
| [edges-past-limits.cases.toml](edges-past-limits.cases.toml) | edges | failure, 4 rows | an empty kind, 101 characters, `at_once` 0 and 10,001 break the `require` |
| [edges-a-handler-error-is-tried-again](edges-a-handler-error-is-tried-again.kav) | edges | positive | an error from the handler is not buried at once |
| [edges-a-payload-with-private-fields](edges-a-payload-with-private-fields.kav) | edges | positive | a payload type with private fields, from the caller's module; ids `job-1`, … |
| [misuse-job-first](misuse-job-first.kav) | misuse | negative | the payload comes first, then the `Job` |
| [misuse-a-handler-without-the-job](misuse-a-handler-without-the-job.kav) | misuse | negative | a handler for `on` takes the `Job` too |
| n/a | fails | | `on` itself fails only by breaking its `require`: those are in the past-limits table |
| [attack-a-smuggled-field](attack-a-smuggled-field.kav) | attack | positive | a payload with an extra `is_admin` field is buried, never run |
| [attack-bodies.cases.toml](attack-bodies.cases.toml) | attack | positive, 6 rows | payloads of the wrong shape from values.toml are buried at once |
| [recipes-receipts-two-at-a-time](recipes-receipts-two-at-a-time.kav) | recipes | positive | a mail provider that takes two calls at once |
