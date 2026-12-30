# jobs.Queue.finish

`queue.finish(id) ! JobError`: removes a job that succeeded. Its key, if it had one, is free again. Cases run it on a memory queue. Documented in [decision 0013](../../../../docs/decisions/0013-background-jobs-on-a-queue-interface.md) and [guide 10](../../../../docs/guide/10-background-jobs.md#one-job-per-key).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-done-job-is-gone](basic-a-done-job-is-gone.kav) | basic | positive | a finished job is no longer in the queue |
| n/a | forms | | one way to write it: a method with one argument |
| [inputs-the-id-from-a-claim](inputs-the-id-from-a-claim.kav) | inputs | positive | the id read from a claimed job, or kept from `add` |
| n/a | nest, chain | | it gives nothing |
| [edges-only-that-job](edges-only-that-job.kav) | edges | positive | of three jobs, only the one finished goes |
| [edges-the-key-is-free-again](edges-the-key-is-free-again.kav) | edges | positive | after finishing, the same key adds a new job |
| [misuse-the-job-not-its-id](misuse-the-job-not-its-id.kav) | misuse | negative | it takes the job's id, not the `Job` |
| [misuse-the-error-not-handled](misuse-the-error-not-handled.kav) | misuse | negative | it can fail, so the call needs `try` or `catch` |
| n/a | fails | | a memory queue never fails to finish; an id it doesn't hold is not documented (Open questions) |
| n/a | places | | covered through [jobs.step](../step/README.md), which finishes what succeeded |
