# jobs.next

`next(policy: Policy, attempt: Int, got: Outcome) -> Next`: what a try's outcome means for try `attempt` (from 1) under `policy`. `Done` finishes; `Hopeless` buries at once; `Failed` tries again, until try `policy.attempts`, after which it buries with "(after N tries)". Requires `attempt >= 1`. Its examples are the contract. Documented in [lib.kav](../../../../packages/jobs/src/lib.kav) and [guide 10](../../../../docs/guide/10-background-jobs.md#a-job-and-its-handler).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-failed-first-try](basic-a-failed-first-try.kav) | basic | positive | the first of five tries failed: try again |
| n/a | forms | | one way to write it: a function of the package with three arguments |
| [inputs-from-a-claimed-job](inputs-from-a-claimed-job.kav) | inputs | positive | the try number read from a claimed `Job` |
| [nest-inside-a-match](nest-inside-a-match.kav) | nest | positive | its result is matched in place |
| n/a | chain | | it gives a `Next`, which has no methods |
| [mix.matrix.toml](mix.matrix.toml) | mix | 3-wise matrix | tries allowed, which try this is, and the outcome |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 5 rows | its four examples, and one try of one |
| [misuse-the-outcome-as-text](misuse-the-outcome-as-text.kav) | misuse | negative | the outcome is an `Outcome`, not text |
| [fails-try-zero](fails-try-zero.kav) | fails | failure | try 0 worked out while running breaks `require attempt >= 1` |
| [stages-try-zero-written](stages-try-zero-written.kav) | stages | negative | try 0 written in the code always breaks the `require`: a compile error |
