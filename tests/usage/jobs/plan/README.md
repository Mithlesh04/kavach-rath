# jobs.plan

`plan(queue: Queue, handlers: Handlers) ! JobError uses Net, Clock`: adds each schedule's job, due at its next slot, unless it is kept already (under the key `every:<kind>`). `work` does it when it starts. Documented in [readme jobs](../../../../packages/jobs/README.md), [guide 10](../../../../docs/guide/10-background-jobs.md#jobs-on-a-schedule) and [decision 0013](../../../../docs/decisions/0013-background-jobs-on-a-queue-interface.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-one-job-per-schedule](basic-one-job-per-schedule.kav) | basic | positive | two schedules, two jobs, each due at its next slot |
| n/a | forms | | one way to write it: a function with two arguments |
| [inputs-handlers-from-a-function](inputs-handlers-from-a-function.kav) | inputs | positive | the handlers built by the app's function |
| n/a | nest, chain | | it gives nothing |
| [places-in-a-task-per-instance](places-in-a-task-per-instance.kav) | places | positive | four instances plan at once: still one job |
| [edges-planned-twice](edges-planned-twice.kav) | edges | positive | planning again adds nothing |
| [edges-no-schedules](edges-no-schedules.kav) | edges | positive | handlers with only typed kinds add nothing |
| [edges-a-buried-schedule-is-kept](edges-a-buried-schedule-is-kept.kav) | edges | positive | a schedule's job someone buried holds its key: plan adds no second one |
| [misuse-the-arguments-swapped](misuse-the-arguments-swapped.kav) | misuse | negative | the queue comes first |
| n/a | fails | | a memory queue never fails; another queue's `JobError` comes back from it |
| [recipes-plan-at-start](recipes-plan-at-start.kav) | recipes | positive | a deploy step plans schedules before any worker starts |
