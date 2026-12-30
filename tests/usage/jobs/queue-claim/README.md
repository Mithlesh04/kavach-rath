# jobs.Queue.claim

`queue.claim(now_ms, lease_ms, most, kinds, limits) -> [Job] ! JobError`: up to `most` jobs of `kinds` due by `now_ms`, highest priority first, then oldest. Each one's try is counted, and it is hidden from other claims until `now_ms + lease_ms` (its lease), so it comes back if its worker dies. A kind in `limits` never has more jobs running (claimed, with the lease not over) than its number. Cases run it on a memory queue. Documented in [decision 0013](../../../../docs/decisions/0013-background-jobs-on-a-queue-interface.md), [guide 10](../../../../docs/guide/10-background-jobs.md#which-job-runs-first-and-how-many-at-once) and [readme jobs](../../../../packages/jobs/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-due-jobs-oldest-first](basic-due-jobs-oldest-first.kav) | basic | positive | due jobs come out oldest first, each on its first try |
| n/a | forms | | one way to write it: a method with five arguments in order |
| [inputs-kinds-and-limits-from-a-handlers-value](inputs-kinds-and-limits-from-a-handlers-value.kav) | inputs | positive | `kinds` from `Handlers.kinds()`, limits written as a dict |
| [nest-count-in-an-interpolation](nest-count-in-an-interpolation.kav) | nest | positive | the count of a claim inside an interpolation |
| [chain-claim-then-finish-each](chain-claim-then-finish-each.kav) | chain | positive | the claimed jobs' ids feed `finish` |
| [mix.matrix.toml](mix.matrix.toml) | mix | 3-wise matrix | a job's state, the kinds asked for and the kind's limit, together |
| [edges-the-lease-ends.cases.toml](edges-the-lease-ends.cases.toml) | edges | positive, 4 rows | one millisecond before the lease ends, at its end, and after |
| [edges-most.cases.toml](edges-most.cases.toml) | edges | positive, 4 rows | `most` of 1, of exactly the number due, and more |
| [edges-limit-per-kind](edges-limit-per-kind.kav) | edges | positive | a kind at its limit waits while another kind goes on |
| [edges-only-the-kinds-asked-for](edges-only-the-kinds-asked-for.kav) | edges | positive | a kind no handler knows waits for a worker that has one |
| [misuse-one-kind-as-text](misuse-one-kind-as-text.kav) | misuse | negative | `kinds` is a list, even of one kind |
| [fails.cases.toml](fails.cases.toml) | fails | failure, 3 rows | `most` or `lease_ms` below 1 is refused with `JobError.Invalid` |
| n/a | places | | covered through [jobs.step](../step/README.md), which claims in a test, a task and `main` |
| [recipes-a-worker-that-died](recipes-a-worker-that-died.kav) | recipes | positive | a job claimed by a worker that died comes back when its lease ends |
