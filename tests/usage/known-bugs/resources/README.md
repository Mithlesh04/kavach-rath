# Resources

Memory: an answer too large to keep for idempotency, a full job queue.

Reported against: Unbounded caches and queues in Express and PHP apps. Each row says which report it comes from in its `name`.

| Case | Category | Check | About |
|---|---|---|---|
| [attack-a-full-job-queue.kav](attack-a-full-job-queue.kav) | attack | positive | past `most`, `add` fails |
| [attack-a-large-answer-is-not-kept.kav](attack-a-large-answer-is-not-kept.kav) | attack | positive | over 64 KiB: the retry is 409, the handler ran once |
