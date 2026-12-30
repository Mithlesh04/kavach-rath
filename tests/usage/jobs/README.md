# jobs

Usage cases for the `jobs` package: background jobs on a `Queue` interface, typed handlers by kind, leases, retries with backoff, buried jobs, keys, priorities, limits per kind, the memory queue, schedules every so often or by the checked `cron"…"` literal, and the worker ([readme jobs](../../../packages/jobs/README.md), [guide 10](../../../docs/guide/10-background-jobs.md), [decision 0013](../../../docs/decisions/0013-background-jobs-on-a-queue-interface.md)). Cases that read the clock freeze it in a `test` block (`time.freeze`) and expect the test to pass; cases about the memory queue's own methods give every time by hand. Only `work`'s cases and `step`'s case of jobs run at once wait on the real clock, each with a bound; two `places-in-main` cases read it, and print nothing that depends on it. Cases count hand-written files plus table rows; a matrix counts once.

| Item | Kind | Cases | About |
|---|---|---|---|
| [job](job/README.md) | type | 8 | `jobs.Job`: a job as a queue hands it out |
| [buried](buried/README.md) | type | 5 | `jobs.Buried`: a job no longer tried, and why |
| [job-error](job-error/README.md) | union | 7 | `jobs.JobError`: a queue unreachable, or a change refused |
| [queue](queue/README.md) | interface | 4 | `jobs.Queue`: where jobs wait; an app implements it |
| [queue-add](queue-add/README.md) | method | 18 | `jobs.Queue.add`: a job with a key and a priority |
| [queue-claim](queue-claim/README.md) | method | 19, 1 matrix | `jobs.Queue.claim`: due jobs, leases, kinds and limits |
| [queue-finish](queue-finish/README.md) | method | 6 | `jobs.Queue.finish`: a job that succeeded |
| [queue-again](queue-again/README.md) | method | 5 | `jobs.Queue.again`: a schedule's next run |
| [queue-retry](queue-retry/README.md) | method | 7 | `jobs.Queue.retry`: a failed job due later |
| [queue-bury](queue-bury/README.md) | method | 6 | `jobs.Queue.bury`: no more tries |
| [queue-buried](queue-buried/README.md) | method | 12 | `jobs.Queue.buried`: the oldest buried jobs |
| [queue-revive](queue-revive/README.md) | method | 8 | `jobs.Queue.revive`: a buried job due again |
| [memory-new](memory-new/README.md) | function | 7 | `jobs.memory.new`: an empty queue in memory |
| [memory-memory-queue](memory-memory-queue/README.md) | type | 7 | `jobs.memory.MemoryQueue`: the memory queue |
| [memory-memory-queue-size](memory-memory-queue-size/README.md) | method | 9 | `jobs.memory.MemoryQueue.size`: jobs not buried |
| [policy](policy/README.md) | type | 35 | `jobs.Policy`: tries, waits, leases, batch, idle |
| [outcome](outcome/README.md) | union | 5 | `jobs.Outcome`: what became of one try |
| [next](next/README.md) | function | 11, 1 matrix | `jobs.next`: what an outcome means for a try |
| [next-type](next-type/README.md) | union | 4 | `jobs.Next`: finish, again or bury |
| [handlers](handlers/README.md) | function | 5 | `jobs.handlers`: handlers for no kind yet |
| [handlers-type](handlers-type/README.md) | type | 5 | `jobs.Handlers` |
| [handlers-on](handlers-on/README.md) | method | 26 | `jobs.Handlers.on`: a typed handler, `at_once`; payload attacks |
| [handlers-every](handlers-every/README.md) | method | 17 | `jobs.Handlers.every`: a schedule every so often |
| [handlers-cron](handlers-cron/README.md) | method | 10 | `jobs.Handlers.cron`: a schedule by a cron expression, in a zone |
| [handlers-kinds](handlers-kinds/README.md) | method | 5 | `jobs.Handlers.kinds`: the kinds a worker claims |
| [add](add/README.md) | function | 33 | `jobs.add`: a typed job, delay, key, priority |
| [plan](plan/README.md) | function | 8 | `jobs.plan`: one job per schedule |
| [revive](revive/README.md) | function | 12 | `jobs.revive`: a buried job tried again now |
| [step](step/README.md) | function | 17 | `jobs.step`: one round of the worker |
| [work](work/README.md) | function | 9 | `jobs.work`: the worker, until cancelled |
| [job-failed](job-failed/README.md) | log event | 4 | `jobs.JobFailed` |
| [job-buried](job-buried/README.md) | log event | 4 | `jobs.JobBuried` |
| [scheduled-run-failed](scheduled-run-failed/README.md) | log event | 4 | `jobs.ScheduledRunFailed` |
| [queue-failed](queue-failed/README.md) | log event | 4 | `jobs.QueueFailed` |
| [next-slot](next-slot/README.md) | function | 21 | `jobs.next_slot`: when a schedule runs next |
| [cron](cron/README.md) | literal | 43, 1 matrix | `jobs.cron`: the `cron"…"` literal, checked when compiling |
| [cron-type](cron-type/README.md) | type | 5 | `jobs.Cron`: made only by the literal |
| [schedule-next](schedule-next/README.md) | function | 23 | `jobs.schedule.next`: the next match, in a zone, through daylight saving |
| [schedule-problems](schedule-problems/README.md) | function | 13, 1 matrix | `jobs.schedule.problems`: the literal's checker, called while running |
| [schedule-every](schedule-every/README.md) | function | 12 | `jobs.schedule.every`: an `Every` schedule |
| [schedule-schedule](schedule-schedule/README.md) | union | 5 | `jobs.schedule.Schedule`: `Every` or `At` |
| [schedule-slot](schedule-slot/README.md) | type | 4 | `jobs.schedule.Slot`: private fields, from `schedule.every` only |

`backoff_cap` and `schedule.next_run` are `pub`, not `pub(out)`: other packages can't call them, so they have no folder.

## Open questions

- **Written values that break an invariant.** Kavach spec 7.7 makes a `require` broken by a written number a compile error, but says nothing of invariants. Is `Policy(attempts: 0)` with the 0 written in the code a compile error or a panic? [policy](policy/README.md) has only the value worked out while running.
- **Requires on a parameter's method.** Is `require kind.len() <= 100` (and `key.len() <= 200`, `(at_once ?? 1) >= 1`) checked when compiling for a written value, as 7.7 does for a parameter compared with a number? The past-limit cases hide their values in a list, so they hold either way.
- **Time limits on a frozen clock.** Does `spawn … within` (each try's `within_ms`) measure the frozen clock of `time.freeze`? No case shows a try stopped for taking too long; the package's own test does it on the real clock.
- **Ids no job has.** What `finish`, `again`, `retry` and `bury` do with an id the queue doesn't hold isn't documented (the memory queue ignores it). No case is written.
- **Job ids and the worker's own log lines.** The memory queue's id form (`job-1`) isn't documented, and `step` logs `JobFailed` and `JobBuried` with the id, so no case checks a line the worker writes; the log-event cases log events made by hand.
- **Payload types the handler can't decode.** Kavach 2.12 makes `json.decode<T>` of a type with private fields, or private to its module, a compile error. Is `on<T>` with such a `T` refused where it is called, and with which code? Every case declares `pub type … { pub … }`.
- **A payload with a duplicate key.** Is `{"item":"pen","qty":2,"qty":9}` refused by `json.decode` (and so buried at once)? The values row `duplicate-key` is left out of [attack-bodies](handlers-on/attack-bodies.cases.toml).
- **Claims that ask for nothing.** The memory queue refuses `claim` with `most` below 1 or `lease_ms` below 1 with `JobError.Invalid`, and `buried` with `most` below 1. Only `most` 0 is asserted by the package's tests; the other rows follow memory.kav's code. Should `Queue`'s docs say it for every queue?
- **Names and macros in other cases.** The checker reads `mon`, `jan` and `@DAILY` too; the docs write them in one case only. No case relies on it.

