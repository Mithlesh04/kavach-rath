# jobs.handlers

`handlers() -> Handlers`: handlers for no kind yet; add them with `on`, `every` and `cron`. Its example: `handlers().kinds().is_empty()`. Documented in [readme jobs](../../../../packages/jobs/README.md) and [guide 10](../../../../docs/guide/10-background-jobs.md#a-job-and-its-handler). The type it gives is in [handlers-type](../handlers-type/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-no-kinds-yet](basic-no-kinds-yet.kav) | basic | positive | no kind has a handler yet |
| n/a | forms | | one way to write it: a function of the package with no arguments |
| n/a | inputs | | it takes no arguments |
| [chain-every-kind-of-handler](chain-every-kind-of-handler.kav) | chain | positive | `on`, `cron` and `every` chained from it, as the guide writes them |
| [places-a-function-that-builds-them](places-a-function-that-builds-them.kav) | places | positive | a function gives the app's handlers, used by every worker |
| [edges-a-worker-with-no-handlers](edges-a-worker-with-no-handlers.kav) | edges | positive | a worker with none claims nothing: the jobs wait |
| [misuse-the-type-called](misuse-the-type-called.kav) | misuse | negative | `Handlers` is not made by its name: its fields are private |
| n/a | fails | | it can't fail |
