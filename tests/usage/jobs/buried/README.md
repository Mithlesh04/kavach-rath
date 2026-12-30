# jobs.Buried

`pub(out) type Buried { job: Job, error: String }`: a job that is no longer tried, and why. `queue.buried(most)` gives a list of them, oldest first. Documented in [readme jobs](../../../../packages/jobs/README.md) and [guide 10](../../../../docs/guide/10-background-jobs.md#buried-jobs).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-from-the-queue](basic-from-the-queue.kav) | basic | positive | the buried job and why, from `queue.buried` |
| [forms-made-by-name](forms-made-by-name.kav) | forms | positive | made with both fields named, for a queue the app writes |
| [types-as-a-handlers-answer](types-as-a-handlers-answer.kav) | types | positive | a list of them as the JSON answer of an operator's route |
| n/a | layout | | made by the tool from other cases |
| [edges-why-after-the-last-try](edges-why-after-the-last-try.kav) | edges | positive | a job that failed its last try is buried with "(after N tries)" |
| [misuse-error-as-a-union](misuse-error-as-a-union.kav) | misuse | negative | why is text, not an error value |
