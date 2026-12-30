# jobs.JobFailed

`pub(out) type JobFailed: LogEvent { kind, id, attempt, error }`: a try of a job failed; it will be tried again. `step` logs it at the `warn` level. Each event is one line: the level in capitals, then the event as `print` shows it (Kavach spec 14.12). Documented in [readme jobs](../../../../packages/jobs/README.md) and [guide 10](../../../../docs/guide/10-background-jobs.md#a-job-and-its-handler).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-logged-as-a-warning](basic-logged-as-a-warning.kav) | basic | positive | the line a worker writes when a try fails |
| [forms-made-by-name](forms-made-by-name.kav) | forms | positive | made with its four fields named, and printed |
| n/a | layout | | made by the tool from other cases |
| [edges-an-error-with-quotes](edges-an-error-with-quotes.kav) | edges | positive | quotes and a line break in the error are escaped, so the line stays one line |
| [misuse-the-attempt-left-out](misuse-the-attempt-left-out.kav) | misuse | negative | every field is needed |
