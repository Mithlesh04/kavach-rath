# jobs.Queue.revive

`queue.revive(id, at_ms) -> Bool ! JobError`: makes buried job `id` due again at `at_ms`, with its tries counted from nothing; `false` when no buried job has that id. Most code calls [jobs.revive](../revive/README.md), which passes now. Cases run it on a memory queue. Documented in [decision 0013](../../../../docs/decisions/0013-background-jobs-on-a-queue-interface.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-true-and-due-again](basic-true-and-due-again.kav) | basic | positive | true, then claimed at `at_ms` on try 1 |
| n/a | forms | | one way to write it: a method with two arguments |
| [inputs-an-id-from-the-list](inputs-an-id-from-the-list.kav) | inputs | positive | the id taken from `buried` |
| [nest-in-an-if](nest-in-an-if.kav) | nest | positive | the result decides an `if` |
| n/a | chain | | it gives a `Bool` |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 4 rows | buried, waiting, unknown, already revived |
| [misuse-the-result-ignored](misuse-the-result-ignored.kav) | misuse | negative | its result can fail, and is a value to read |
| n/a | fails | | a memory queue never fails here; `false` is an answer, not a failure |
| n/a | places | | covered through [jobs.revive](../revive/README.md) |
