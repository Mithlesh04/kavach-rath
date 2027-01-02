---
title: "jobs"
nav_order: 9
parent: API
---

{% raw %}
# jobs

Background jobs: work that runs after a request, on whichever instance is free, and is tried again when it fails ([decision 0013](../decisions/0013-background-jobs-on-a-queue-interface.html)). Capabilities: `Net`, `Clock`, `Random`.

- **Jobs wait in a `Queue`,** an interface with eight methods. `memory.new()` keeps them in this process, for tests and for an app with one instance. An app with a database keeps them in its own tables and adds a job **in the same transaction** as the change it is about, so both are kept or neither is (the outbox pattern). [examples/06-orders-pg](../examples/06-orders-pg.html) does it in PostgreSQL, in under 200 lines.
- **Typed handlers by kind:** a job's payload is JSON, decoded into the handler's type. A payload that doesn't fit is buried at once, because trying again can't help. A worker claims only the kinds it has handlers for, so during a rolling deploy older instances leave new kinds to newer ones.
- **Retries with backoff:** a failed try is tried again after a random wait, up to a cap that doubles each time (full jitter). After `attempts` tries the job is buried: kept, with why, and not tried again until someone revives it (`queue.buried(most)` lists them, `revive(queue, id)` tries one again with all its tries).
- **Leases:** a claimed job is hidden for `lease_ms`, and comes back if its worker dies. Each try has `within_ms` to finish, always less than the lease.
- **Schedules:** `handlers().cron("report", cron"0 9 * * MON-FRI", report, zone: berlin)` runs `report` at 09:00 on weekdays, on Berlin's clocks; the expression is checked when the program is compiled. `handlers().every("tick", 60_000, tick)` runs every minute. Each schedule is one job, kept under the key `every:report`, so it runs once per slot however many instances run workers, whatever their clocks say. Missed slots aren't made up.
- **Keys:** `add(queue, kind, value, key: "sync:customer-7")` adds nothing while a job with that key is kept, and gives that job's id.
- **Priorities:** `add(queue, "mail", reset, priority: 10)`: of the jobs due, a higher priority is claimed first, then the longest due.
- **Limits per kind:** `handlers().on("receipt", send, at_once: 2)`: no more than two receipts run at the same time, on all workers of all instances together, for a service that takes only so many calls.
- **At least once:** a job can run twice (for example, its worker dies after the work but before `finish`). Make handlers safe to repeat: each gets the `Job`, whose `id` stays the same on every try.

```kavach
use jobs
use jobs.{Job}
use jobs.memory

type Receipt {
    order: String
}

fn send_receipt(r: Receipt, job: Job) ! MailError uses Net {
    try mail.send(r.order, idempotency_key: job.id)
}

const queue = memory.new()
const work = jobs.handlers().on<Receipt, MailError>("receipt", send_receipt)
const _worker = spawn jobs.work(queue, work)                   // runs until cancelled
const _id = try jobs.add(queue, "receipt", Receipt(order: "o-1"))
```

| Function or type | What |
|---|---|
| `handlers().on<T, E>(kind, fn(T, Job) ! E, at_once: none)` | The handler for jobs of `kind`, with payloads of type `T`; with `at_once`, at most that many of them run at the same time, on all workers |
| `handlers().every<E>(kind, every_ms, fn(Job) ! E, offset_ms: 0)` | A schedule: `kind` runs at `offset_ms` past each multiple of `every_ms` (UTC) |
| `handlers().cron<E>(kind, when: Cron, fn(Job) ! E, zone: none)` | A schedule: `kind` runs whenever the cron expression `when` matches the clocks of `zone` (UTC when none) |
| `cron"…"` | A `Cron`: five fields, minute hour day month weekday (`*`, `5`, `1-5`, `*/15`, `MON-FRI`, lists with commas), or `@hourly`, `@daily`, `@weekly`, `@monthly`, `@yearly`; a mistake is a compile error |
| `plan(queue, handlers)` | Adds each schedule's job unless it is kept; `work` does it when it starts |
| `next_slot(now_ms, every_ms, offset_ms: 0) -> Int` | When a schedule runs next |
| `add<T>(queue, kind, value, after_ms: 0, key: "", priority: 0) -> String ! JobError` | Adds a job, due `after_ms` from now, unless one with `key` is kept; gives its id. A higher `priority` (-1000 to 1000) is claimed first |
| `revive(queue, id) -> Bool ! JobError` | Tries a buried job again now, with all its tries; false when no buried job has that id |
| `work(queue, handlers, policy)` | Runs jobs until cancelled; logs queue errors (`QueueFailed`) and goes on |
| `step(queue, handlers, policy) -> Int ! JobError` | One round of `work`: claims, runs and settles due jobs; gives how many |
| `Policy(attempts: 5, base_ms: 1_000, most_ms: 3_600_000, within_ms: 60_000, lease_ms: 300_000, batch: 8, idle_ms: 1_000)` | How a worker runs jobs. `batch` jobs run at once |
| `Queue` | `add` (with a priority), `claim` (only the worker's kinds, with the limits per kind), `finish`, `again`, `retry`, `bury`, `buried`, `revive`: implement it on your database |
| `Buried` | A buried job and why (`queue.buried(most)`, oldest first) |
| `memory.new(most: 100_000) -> MemoryQueue` | A queue in memory of at most `most` jobs (past it, `add` fails with `Unavailable`); buried jobs past a tenth of `most` drop the oldest; `size()` counts the jobs not buried |
| `JobFailed`, `JobBuried`, `ScheduledRunFailed`, `QueueFailed` | Log events: a try failed, a job was given up, a scheduled run failed its last try (the schedule goes on), the queue couldn't be reached |

**Details.**
- A `Policy` or `on(at_once:)` written with a value its rules refuse (`Policy(attempts: 0)`, `at_once: 0`) is a compile error. A rule on a method's result, such as `kind.len() <= 100`, is checked when it runs: a kind of 101 written characters panics there.
- `finish`, `again`, `retry` and `bury` with an id the queue doesn't hold do nothing, in the memory queue; a queue of your own should do the same.
- A payload that isn't JSON, or gives a key twice, can't be decoded, so its job is buried at once.
- The memory queue refuses `claim` with `most` or `lease_ms` below 1, and `buried` with `most` below 1 (`JobError.Invalid`); a queue of your own should too.
- A cron expression's names and macros are read in any case: `mon`, `MON`, `jan`, `@daily`, `@DAILY`.
- The memory queue's ids are `job-1`, `job-2`, … in the order jobs were added. Another queue gives ids of its own form: treat an id as text.
- A payload type with private fields works when it is the caller's own: Kavach checks the decoding where `on<T>` gets its real type (2.12), in the module that may make the value itself. Its fields need no `pub`.

| File | What |
|---|---|
| [src/lib.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/jobs/src/lib.kav) | `Queue`, `Job`, `Policy`, handlers, the worker |
| [src/schedule.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/jobs/src/schedule.kav) | Schedules: every so often, or by a cron expression (what it may say, and when it next runs) |
| [src/memory.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/jobs/src/memory.kav) | `MemoryQueue` |
| [src/lib.test.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/jobs/src/lib.test.kav) | A job's life: run, retried, buried, revived, scheduled (every so often, or by cron in a zone through daylight saving), added once by key, timed out, run with others at once |
| [src/memory.test.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/jobs/src/memory.test.kav) | The memory queue: order, leases, finish, retry, bury, revive, keys, again, priorities, limits per kind |

{% endraw %}
