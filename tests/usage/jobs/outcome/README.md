# jobs.Outcome

`pub(out) type Outcome = Done | Failed(error: String) | Hopeless(error: String)`: what became of one try: done, failed (try again), or failed in a way trying again can't fix (no handler, a payload that doesn't decode). The worker makes these from what a handler did; [`jobs.next`](../next/README.md) turns one into what to do next. Documented in [lib.kav](../../../../packages/jobs/src/lib.kav) and [readme jobs](../../../../packages/jobs/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-each-outcome-and-what-follows](basic-each-outcome-and-what-follows.kav) | basic | positive | each variant given to `next` |
| [forms-every-variant](forms-every-variant.kav) | forms | positive | the three variants made and printed |
| n/a | layout | | made by the tool from other cases |
| [mix-made-from-a-result](mix-made-from-a-result.kav) | mix | positive | an app's own runner turns a call's error into `Failed` |
| [edges-an-empty-error](edges-an-empty-error.kav) | edges | positive | `Failed` with an empty error is still a failure |
| [misuse-done-with-an-error](misuse-done-with-an-error.kav) | misuse | negative | `Done` carries nothing |
