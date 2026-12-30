# jobs.Handlers

`pub(out) type Handlers`: the handler for each kind of job, which kinds run on a schedule, and how many of a kind may run at once. Its fields are private: [`jobs.handlers()`](../handlers/README.md) makes an empty one, and its methods [`on`](../handlers-on/README.md), [`every`](../handlers-every/README.md), [`cron`](../handlers-cron/README.md) and [`kinds`](../handlers-kinds/README.md) build and read it. The folder is `handlers-type` because the function `jobs.handlers` has the folder `handlers`. Documented in [readme jobs](../../../../packages/jobs/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-given-to-a-worker](basic-given-to-a-worker.kav) | basic | positive | a `Handlers` value given to `step` runs its kind |
| [forms-each-method-gives-a-new-value](forms-each-method-gives-a-new-value.kav) | forms | positive | `on` gives a new value; the one it was called on is unchanged |
| n/a | layout | | made by the tool from other cases |
| [types-a-parameter](types-a-parameter.kav) | types | positive | a function takes `Handlers` and adds one more kind |
| [edges-the-same-kind-twice](edges-the-same-kind-twice.kav) | edges | positive | a second handler for a kind replaces the first |
| [misuse-fields-read](misuse-fields-read.kav) | misuse | negative | its fields are private outside the package |
