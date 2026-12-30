# jobs.Queue.again

`queue.again(id, at_ms) ! JobError`: makes a job that succeeded due again at `at_ms`, with its tries counted from nothing: a schedule's next run. Cases run it on a memory queue. Documented in [decision 0013](../../../../docs/decisions/0013-background-jobs-on-a-queue-interface.md) ("`again` makes the same row due at the next slot").

| Case | Category | Check | About |
|---|---|---|---|
| [basic-due-at-the-next-slot](basic-due-at-the-next-slot.kav) | basic | positive | the job is due again at `at_ms`, on its first try |
| n/a | forms | | one way to write it: a method with two arguments |
| [inputs-the-time-from-next-slot](inputs-the-time-from-next-slot.kav) | inputs | positive | `at_ms` from `jobs.next_slot` |
| n/a | nest, chain | | it gives nothing |
| [edges-tries-start-again](edges-tries-start-again.kav) | edges | positive | after three tries, the next run is try 1 |
| [edges-the-same-id-and-key](edges-the-same-id-and-key.kav) | edges | positive | the job keeps its id, and its key stays held |
| [misuse-a-duration-for-the-time](misuse-a-duration-for-the-time.kav) | misuse | negative | `at_ms` is a moment in milliseconds, not a `Duration` |
| n/a | fails | | a memory queue never fails here |
| n/a | places | | covered through [jobs.step](../step/README.md), which calls it for schedules |
