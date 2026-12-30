# jobs.step

`step(queue: Queue, handlers: Handlers, policy: Policy = Policy()) -> Int ! JobError uses Net, Clock, Random`: one round of `work`. It claims the due jobs of the handlers' kinds (up to `policy.batch`, within the kinds' limits), runs them at once, each with `policy.within_ms`, and then finishes, retries or buries each one. It gives how many jobs it ran. Retries wait a random time up to a cap that doubles after each failure. Documented in [readme jobs](../../../../packages/jobs/README.md), [guide 10](../../../../docs/guide/10-background-jobs.md) and [decision 0013](../../../../docs/decisions/0013-background-jobs-on-a-queue-interface.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-runs-what-is-due](basic-runs-what-is-due.kav) | basic | positive | two due jobs run, and the count is 2 |
| [forms-with-and-without-a-policy](forms-with-and-without-a-policy.kav) | forms | positive | the default policy, or one given |
| [inputs-a-policy-from-settings](inputs-a-policy-from-settings.kav) | inputs | positive | the batch read from a setting |
| [nest-in-a-while-condition](nest-in-a-while-condition.kav) | nest | positive | rounds until a round runs nothing |
| [chain-retried-then-buried](chain-retried-then-buried.kav) | chain | positive | three rounds of a failing job: two retries, then buried |
| [places-in-a-task](places-in-a-task.kav) | places | positive | a round run in a spawned task |
| [places-in-main](places-in-main.kav) | places | positive | `main` drains a queue once at start, as a one-off command does |
| [mix-jobs-run-at-once](mix-jobs-run-at-once.kav) | mix | positive | the jobs of one round run at the same time |
| [edges-outcomes.cases.toml](edges-outcomes.cases.toml) | edges | positive, 5 rows | done, failed with tries left, failed on the last try, a payload that doesn't fit, a kind nobody handles |
| [edges-nothing-due](edges-nothing-due.kav) | edges | positive | an empty queue, or one whose jobs are due later, gives 0 |
| [edges-batch-limits-a-round](edges-batch-limits-a-round.kav) | edges | positive | a round runs at most `batch` jobs |
| [misuse-the-count-ignored-without-handling](misuse-the-count-ignored-without-handling.kav) | misuse | negative | it can fail: a bare call is refused |
| n/a | fails | | a memory queue never fails; another queue's `JobError` comes back from `step` (and `work` logs it: [work](../work/README.md)) |
| [recipes-a-test-runs-the-worker-by-hand](recipes-a-test-runs-the-worker-by-hand.kav) | recipes | positive | a test adds a job, runs one round, and checks what the handler did |
