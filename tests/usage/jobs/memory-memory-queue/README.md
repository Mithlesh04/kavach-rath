# jobs.memory.MemoryQueue

`pub(out) type MemoryQueue: Queue`: the jobs of a queue kept in memory, oldest first. Its fields are private, so the only way to get one is `memory.new()`. It implements every method of [`Queue`](../queue/README.md), and adds `size()`. Documented in [readme jobs](../../../../packages/jobs/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-given-where-a-queue-goes](basic-given-where-a-queue-goes.kav) | basic | positive | a `MemoryQueue` is given to a function that takes any `Queue` |
| [forms-only-from-new](forms-only-from-new.kav) | forms | positive | `memory.new()`, with the type written or inferred |
| [forms-copies-share-the-jobs](forms-copies-share-the-jobs.kav) | forms | positive | a copy of the value is the same queue |
| n/a | layout | | made by the tool from other cases |
| [types-a-list-of-queues](types-a-list-of-queues.kav) | types | positive | queues kept in a list, typed `[Queue]` |
| [places-shared-by-tasks](places-shared-by-tasks.kav) | places | positive | tasks add to one queue at once, and none is lost |
| [edges-an-empty-queue-claims-nothing](edges-an-empty-queue-claims-nothing.kav) | edges | positive | an empty queue gives no jobs and no buried ones |
| [misuse-made-by-hand](misuse-made-by-hand.kav) | misuse | negative | its fields are private: it can't be made by name |
| n/a | fails | | the type itself has no failure; its methods' are in their folders |
