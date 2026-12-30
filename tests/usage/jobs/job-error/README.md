# jobs.JobError

`pub(out) type JobError = Unavailable(reason: String) | Invalid(reason: String)`: a queue that couldn't be reached (`Unavailable`), or that refused a change (`Invalid`). Every `Queue` method, `jobs.add`, `plan`, `revive` and `step` fail with it. Documented in [lib.kav](../../../../packages/jobs/src/lib.kav) and [readme jobs](../../../../packages/jobs/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-refused-claim](basic-a-refused-claim.kav) | basic | positive | the memory queue refuses a claim for nothing with `Invalid` |
| [forms-each-variant](forms-each-variant.kav) | forms | positive | both variants made, matched and printed |
| [forms-failed-by-an-apps-queue](forms-failed-by-an-apps-queue.kav) | forms | positive | an app's queue fails with `Unavailable` when its database is down |
| n/a | layout | | made by the tool from other cases |
| [mix-mapped-to-an-api-error](mix-mapped-to-an-api-error.kav) | mix | positive | a handler answers 503 when the queue is unavailable |
| [edges-an-empty-reason](edges-an-empty-reason.kav) | edges | positive | a reason may be empty |
| [misuse-a-variant-without-its-type](misuse-a-variant-without-its-type.kav) | misuse | negative | a variant is written with its type's name |
| [misuse-a-match-missing-a-variant](misuse-a-match-missing-a-variant.kav) | misuse | negative | a `match` must cover both variants |
