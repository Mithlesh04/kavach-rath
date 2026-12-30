# jobs.work

`work(queue: Queue, handlers: Handlers, policy: Policy = Policy()) uses Net, Clock, Random`: runs jobs from `queue` until cancelled. It plans the schedules' jobs (`plan`), then repeats [`step`](../step/README.md), waiting `policy.idle_ms` after a round that ran nothing. A queue error is logged (`QueueFailed`), and the worker waits `idle_ms` and goes on. It gives nothing and never fails, so it is spawned: `spawn jobs.work(queue, work)`. Documented in [readme jobs](../../../../packages/jobs/README.md), [guide 10](../../../../docs/guide/10-background-jobs.md#a-job-and-its-handler) and [decision 0013](../../../../docs/decisions/0013-background-jobs-on-a-queue-interface.md). Its cases wait on the clock for the worker, with a bound, and stop it when they are done.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-spawned-worker-runs-a-job](basic-a-spawned-worker-runs-a-job.kav) | basic | positive | a job added after the worker starts is run |
| [forms-with-a-policy](forms-with-a-policy.kav) | forms | positive | the policy given by name |
| n/a | inputs | | its inputs are `step`'s: see [step](../step/README.md) |
| n/a | nest, chain | | it gives nothing and runs until cancelled |
| [places-in-main](places-in-main.kav) | places | positive | `main` spawns it, as the guide does |
| [places-several-workers-share-a-queue](places-several-workers-share-a-queue.kav) | places | positive | two workers on one queue run each job once |
| [edges-plans-schedules-when-it-starts](edges-plans-schedules-when-it-starts.kav) | edges | positive | a schedule's job is added as the worker starts |
| [edges-stops-when-cancelled](edges-stops-when-cancelled.kav) | edges | positive | an idle worker stops when cancelled |
| [fails-a-queue-error-is-logged-and-it-goes-on](fails-a-queue-error-is-logged-and-it-goes-on.kav) | fails | positive | a queue that fails at first: the worker goes on and runs the job |
| [misuse-handled-as-if-it-could-fail](misuse-handled-as-if-it-could-fail.kav) | misuse | negative | `work` never fails: `try` on it is refused |
| [misuse-its-result-kept](misuse-its-result-kept.kav) | misuse | negative | `work` gives no value |
