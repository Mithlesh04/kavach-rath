# jobs.memory.new

`memory.new(most: 100_000) -> MemoryQueue`: an empty queue kept in this process's memory, shared by every task. For tests, and for an app with one instance that may lose its waiting jobs when it stops. Documented in [readme jobs](../../../../packages/jobs/README.md) and [guide 10](../../../../docs/guide/10-background-jobs.md#keep-jobs-in-your-database).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-an-empty-queue](basic-an-empty-queue.kav) | basic | positive | a new queue holds no jobs |
| n/a | forms | | one way to write it: a function of the module with no arguments |
| n/a | inputs | | it takes no arguments |
| [nest-size-of-a-new-queue](nest-size-of-a-new-queue.kav) | nest | positive | inside an interpolation, through `size` |
| [chain-add-then-count](chain-add-then-count.kav) | chain | positive | the new queue takes jobs at once |
| [places-in-the-apps-state](places-in-the-apps-state.kav) | places | positive | kept in a record the app shares |
| [edges-two-queues-share-nothing](edges-two-queues-share-nothing.kav) | edges | positive | each call gives a queue of its own |
| [misuse-room-for-no-jobs](misuse-room-for-no-jobs.kav) | misuse | negative | `most: 0` breaks the `require` |
| n/a | fails | | nothing documented can fail: it only makes an empty queue |
| [recipes-a-queue-per-test](recipes-a-queue-per-test.kav) | recipes | positive | each test starts from an empty queue |
