# jobs.memory.MemoryQueue.size

`queue.size() -> Int`: how many jobs of a memory queue are waiting or running, buried ones left out. Documented in [readme jobs](../../../../packages/jobs/README.md) ("`size()` counts the jobs not buried").

| Case | Category | Check | About |
|---|---|---|---|
| [basic-jobs-waiting](basic-jobs-waiting.kav) | basic | positive | two jobs added, two counted |
| n/a | forms | | one way to write it: a method with no arguments |
| n/a | inputs | | it takes no arguments |
| [nest-in-a-condition](nest-in-a-condition.kav) | nest | positive | inside a `while` condition |
| n/a | chain | | it gives an `Int`; nothing of the queue follows it |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 6 rows | waiting, running, finished, retried, buried and revived jobs |
| [misuse-called-on-the-interface](misuse-called-on-the-interface.kav) | misuse | negative | `size` is `MemoryQueue`'s own, not `Queue`'s |
| n/a | fails | | it can't fail |
