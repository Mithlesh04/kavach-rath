# jobs.JobBuried

`pub(out) type JobBuried: LogEvent { kind, id, error }`: a job was buried, with no more tries. The worker logs it at the `error` level when a job fails its last try, or at once when trying again can't help. Documented in [readme jobs](../../../../packages/jobs/README.md) and [guide 10](../../../../docs/guide/10-background-jobs.md#a-job-and-its-handler).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-logged-as-an-error](basic-logged-as-an-error.kav) | basic | positive | the line a worker writes when it buries a job |
| [forms-made-by-name](forms-made-by-name.kav) | forms | positive | made with its fields named, and printed |
| n/a | layout | | made by the tool from other cases |
| [edges-why-after-the-last-try](edges-why-after-the-last-try.kav) | edges | positive | the error the worker gives after the last try, with its count |
| [misuse-an-attempt-given](misuse-an-attempt-given.kav) | misuse | negative | it has no `attempt` field |
