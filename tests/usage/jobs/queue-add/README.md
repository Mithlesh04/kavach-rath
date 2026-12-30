# jobs.Queue.add

`queue.add(kind, payload, at_ms, key, priority) -> String ! JobError`: adds a job of `kind` due at `at_ms` and gives its id. Of the jobs due, a higher `priority` is claimed first. With a `key` (not empty), it adds nothing while a job with that key is kept (waiting, running or buried), and gives that job's id. Cases run it on a memory queue. Documented in [decision 0013](../../../../docs/decisions/0013-background-jobs-on-a-queue-interface.md) and [lib.kav's `Queue`](../../../../packages/jobs/src/lib.kav). Workers usually call it through [jobs.add](../add/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-gives-an-id](basic-gives-an-id.kav) | basic | positive | an id comes back, and the job waits |
| n/a | forms | | one way to write it: a method with five arguments in order |
| [inputs-from-variables-and-calls](inputs-from-variables-and-calls.kav) | inputs | positive | each argument from a variable, an expression or a call |
| [chain-added-then-claimed](chain-added-then-claimed.kav) | chain | positive | the job a claim gives back has the kind and payload added |
| [mix-keys-in-a-loop](mix-keys-in-a-loop.kav) | mix | positive | requests for the same customer in a loop add one job each |
| [edges-keys.cases.toml](edges-keys.cases.toml) | edges | positive, 7 rows | with and without a key, while waiting, running, buried and after finishing |
| [edges-priorities.cases.toml](edges-priorities.cases.toml) | edges | positive, 4 rows | -1000, 0, 1000: a higher priority is claimed first |
| [misuse-the-priority-left-out](misuse-the-priority-left-out.kav) | misuse | negative | an interface method has no defaults: all five arguments are given |
| [misuse-a-record-as-payload](misuse-a-record-as-payload.kav) | misuse | negative | the payload is JSON text; `jobs.add` turns a value into it |
| n/a | fails | | a memory queue never fails to add; a queue that can't be reached fails with `JobError.Unavailable` (that is the app's own queue) |
| n/a | places | | covered through [jobs.add](../add/README.md), which calls it in a handler, a test, a task and `main` |
| [recipes-one-sync-per-customer](recipes-one-sync-per-customer.kav) | recipes | positive | a key keeps one sync job per customer |
