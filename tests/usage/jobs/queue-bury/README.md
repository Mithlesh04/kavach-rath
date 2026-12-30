# jobs.Queue.bury

`queue.bury(id, error) ! JobError`: stops trying a job, keeping it and why for people to look at. A buried job is never claimed, isn't counted by `size()`, and still holds its key. Cases run it on a memory queue. Documented in [decision 0013](../../../../docs/decisions/0013-background-jobs-on-a-queue-interface.md) and [guide 10](../../../../docs/guide/10-background-jobs.md#buried-jobs).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-kept-with-why](basic-kept-with-why.kav) | basic | positive | a buried job is listed with its error, and not claimed |
| n/a | forms | | one way to write it: a method with two arguments |
| [inputs-why-built-in-an-interpolation](inputs-why-built-in-an-interpolation.kav) | inputs | positive | the error written from the try count |
| n/a | nest, chain | | it gives nothing |
| [edges-never-claimed-again](edges-never-claimed-again.kav) | edges | positive | long after, with any lease, it is not claimed |
| [edges-the-key-stays-held](edges-the-key-stays-held.kav) | edges | positive | an add with its key gives the buried job's id |
| [edges-an-empty-reason](edges-an-empty-reason.kav) | edges | positive | an empty error is kept as it is |
| [misuse-the-id-left-out](misuse-the-id-left-out.kav) | misuse | negative | the job's id comes first; the reason alone is refused |
| n/a | fails | | a memory queue never fails here |
| n/a | places | | covered through [jobs.step](../step/README.md), which buries hopeless jobs |
