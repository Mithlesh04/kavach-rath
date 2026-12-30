# jobs.Job

`pub(out) type Job { id, kind, payload, attempt }`: a job as a queue hands it out: its id, its kind, its payload (JSON text) and which try this is (1 for the first). Every typed handler gets it beside the payload, so it can use `job.id` as an idempotency key: the id stays the same on every try. Documented in [readme jobs](../../../../packages/jobs/README.md) and [guide 10](../../../../docs/guide/10-background-jobs.md#safe-to-repeat).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-read-its-fields](basic-read-its-fields.kav) | basic | positive | a claimed job's four fields |
| [forms-made-by-name](forms-made-by-name.kav) | forms | positive | made with its fields named, for a queue the app writes |
| [forms-copied-with-a-new-try](forms-copied-with-a-new-try.kav) | forms | positive | `with` makes the next try's job |
| n/a | layout | | made by the tool from other cases |
| [places-a-handlers-second-argument](places-a-handlers-second-argument.kav) | places | positive | a handler reads `job.id` and `job.attempt` on every try |
| [edges-the-same-id-every-try](edges-the-same-id-every-try.kav) | edges | positive | the id doesn't change between tries; the attempt does |
| [edges-text-in-any-script](edges-text-in-any-script.kav) | edges | positive | a payload with Japanese and emoji comes back as it went in |
| [misuse-a-field-left-out](misuse-a-field-left-out.kav) | misuse | negative | all four fields are needed; none has a default |
| [misuse-attempt-as-text](misuse-attempt-as-text.kav) | misuse | negative | `attempt` is an `Int` |
