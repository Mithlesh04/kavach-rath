# jobs.Queue.retry

`queue.retry(id, at_ms, error) ! JobError`: makes a failed job due again at `at_ms`, keeping why it failed. Unlike `again`, its tries go on counting. Cases run it on a memory queue. Documented in [decision 0013](../../../../docs/decisions/0013-background-jobs-on-a-queue-interface.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-due-later-with-its-try-counted](basic-due-later-with-its-try-counted.kav) | basic | positive | hidden until `at_ms`, then claimed on try 2 |
| n/a | forms | | one way to write it: a method with three arguments |
| [inputs-the-wait-from-an-expression](inputs-the-wait-from-an-expression.kav) | inputs | positive | `at_ms` as now plus a wait, the error from an error value |
| n/a | nest, chain | | it gives nothing |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 3 rows | due in the past, now, and later |
| [edges-the-lease-is-dropped](edges-the-lease-is-dropped.kav) | edges | positive | a retried job isn't held by its old lease |
| [misuse-the-error-left-out](misuse-the-error-left-out.kav) | misuse | negative | why it failed is part of the call |
| n/a | fails | | a memory queue never fails here |
| n/a | places | | covered through [jobs.step](../step/README.md), which retries what failed |
