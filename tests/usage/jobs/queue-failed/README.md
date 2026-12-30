# jobs.QueueFailed

`pub(out) type QueueFailed: LogEvent { error }`: the queue couldn't be read or changed. `work` logs it at the `error` level, waits `idle_ms`, and looks again. Documented in [readme jobs](../../../../packages/jobs/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-logged-as-an-error](basic-logged-as-an-error.kav) | basic | positive | the line written when the queue can't be reached |
| [forms-from-a-job-error](forms-from-a-job-error.kav) | forms | positive | made from a `JobError` as text, as the worker does |
| n/a | layout | | made by the tool from other cases |
| [edges-an-empty-error](edges-an-empty-error.kav) | edges | positive | an empty error still makes a line |
| [misuse-the-job-error-itself](misuse-the-job-error-itself.kav) | misuse | negative | its error is text, not the `JobError` |
