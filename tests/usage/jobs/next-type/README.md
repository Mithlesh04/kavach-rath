# jobs.Next

`pub(out) type Next = Finish | Again(error: String) | Bury(error: String)`: what to do with a job after a try: finish it, try it again later, or bury it. [`jobs.next`](../next/README.md) gives one; the worker acts on it. The folder is `next-type` because the function `jobs.next` has the folder `next`. Documented in [lib.kav](../../../../packages/jobs/src/lib.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-acted-on-with-match](basic-acted-on-with-match.kav) | basic | positive | a worker's `match` over the three answers |
| [forms-every-variant](forms-every-variant.kav) | forms | positive | the variants made and compared |
| n/a | layout | | made by the tool from other cases |
| [edges-compared-with-equals](edges-compared-with-equals.kav) | edges | positive | two answers are equal only with the same error |
| [misuse-a-match-missing-bury](misuse-a-match-missing-bury.kav) | misuse | negative | a `match` must cover all three |
