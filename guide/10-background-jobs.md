---
title: "10. Background jobs"
nav_order: 10
parent: Guide
---

{% raw %}
# 10. Background jobs

Some work shouldn't hold up a request's answer, or must happen even when it fails the first time: sending a receipt, calling a payment provider, resizing a photo. Give it to a background job ([jobs package](../api/jobs.html), [decision 0013](../decisions/0013-background-jobs-on-a-queue-interface.html)).

## A job and its handler

A job has a kind and a payload. The handler for a kind takes the payload as a typed value, and the `Job` itself:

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

fn main() ! Error uses Net, Clock, Random {
    const queue = memory.new()
    const work = jobs.handlers().on<Receipt, MailError>("receipt", send_receipt)
    const _worker = spawn jobs.work(queue, work)
    // … then, in a handler:
    const _id = try jobs.add(queue, "receipt", Receipt(order: "o-1"))
}
```

A failed try is tried again after a random wait that grows each time. After the last try (5 by default), the job is **buried**: kept, with the reason, and not tried again until someone revives it (below). The log gets `JobFailed` for each failed try and `JobBuried` when a job is given up.

## Safe to repeat

A job runs **at least once**, not exactly once. If a worker dies after sending the email but before marking the job done, the job comes back when its lease ends, and runs again.

So write every handler to be safe to repeat:

- A row insert uses `on conflict do nothing`.
- A call to another service sends `job.id` as its idempotency key ([client](../api/client.html)).

The id is the same on every try.

## Keep jobs in your database

`memory.new()` loses its jobs when the process stops. A real service keeps them in its database, in a table of its own, and implements the `Queue` interface on it: about ten short statements.

Then the job can be added **in the same transaction** as the change it is about. The order and its receipt job are kept together, or not at all. This is the outbox pattern: there is never an order whose receipt is forgotten, and never a receipt for an order that was rolled back.

```kavach
const rows = try pool.using(db => try pg.transaction(db, tx => try place_on(tx, params, job)), within: 2.seconds)
```

[examples/06-orders-pg](../examples/06-orders-pg.html) does it in PostgreSQL: `queue.kav` is the `Queue` to copy. Workers on every instance claim jobs with `for update skip locked`, so two never take the same job.

## Jobs on a schedule

`cron` names a kind that runs on its own, whenever a cron expression matches the clocks of a time zone. `every` runs one every so often: `offset_ms` past each multiple of `every_ms` since the Unix epoch.

```kavach
use jobs.{cron}

const berlin = try time.zone("Europe/Berlin")
const work = jobs.handlers()
    .on<Receipt, MailError>("receipt", send_receipt)
    .cron<ReportError>("report", cron"0 9 * * MON-FRI", send_report, zone: berlin) // 09:00 on weekdays, in Berlin
    .every<SyncError>("sync", 300_000, sync_prices)                                // every five minutes
```

A cron expression has five fields: minute (0-59), hour (0-23), day (1-31), month (1-12 or `JAN`-`DEC`) and weekday (0-7, Sunday is 0 and 7, or `SUN`-`SAT`). Each is `*`, a number, a range `1-5`, a step `*/15` or `1-30/2`, or a list of them with commas. `@hourly`, `@daily`, `@weekly`, `@monthly` and `@yearly` stand for the usual ones. A mistake, such as `cron"0 24 * * *"` or a date that never comes (`0 0 30 2 *`), is a **compile error**. As in every cron, a day must match both the day and the weekday fields, except when both are given without `*`: `0 0 1,15 * MON` runs on the 1st, the 15th, and every Monday.

Without a `zone`, times are UTC. With one, daylight saving is handled: a time the clocks skip (02:30 on the night they jump forward) runs when the gap ends, and a time they repeat runs only the first time.

Each schedule is **one job**, kept under the key `every:report`. Every worker adds it when it starts, but the key keeps it to one, so the report runs once a day however many instances you run, and whatever their clocks say. After a run, the same job is due at the next slot. A run that fails is tried again as any job is; after its last try it is logged as `ScheduledRunFailed`, and the schedule goes on at its next slot. Slots missed while no worker ran are not made up.

## Which job runs first, and how many at once

Of the jobs due, a higher `priority` is claimed first, then the one due longest: `jobs.add(queue, "mail", reset, priority: 10)` sends a password reset before the newsletter waiting since this morning. Priorities are -1000 to 1000, and 0 when not given.

Some work must not run too many at once: a mail provider that takes two calls at a time, or image resizing that fills a machine. `at_once` sets that, for a kind, on all workers of all instances together:

```kavach
const work = jobs.handlers()
    .on<Receipt, MailError>("receipt", send_receipt, at_once: 2)
```

A third receipt waits until one of the two finishes, or its lease ends. Other kinds go on meanwhile. A queue in a database counts the running jobs as it claims, one claim at a time ([examples/06-orders-pg](../examples/06-orders-pg.html) takes an advisory lock), so two instances can't both see room for the same job.

## One job per key

Give a job a `key` and it is added only while no job with that key is kept: ``jobs.add(queue, "sync", s, key: `sync:{customer.id}`)`` adds one sync, however many requests ask for it. Once that job is finished, the key is free again.

## Buried jobs

A buried job waits for a person. `queue.buried(most)` lists the oldest ones, each with why it was given up. Once the cause is fixed (a bug fixed, a service back), `jobs.revive(queue, id)` makes the job due at once, with all its tries again:

```kavach
const waiting = try queue.buried(100)
const revived = try jobs.revive(queue, waiting[0].job.id)
```

Put these behind routes only operators may use. [examples/06-orders-pg](../examples/06-orders-pg.html) has `GET /jobs/buried` and `POST /jobs/:id/revive` for the `ops` role, and logs who revived what (`ops.kav`).

## Tuning

`jobs.Policy` sets how a worker runs:

| Field | Default | What |
|---|---|---|
| `attempts` | 5 | Tries in all, before the job is buried |
| `base_ms`, `most_ms` | 1 s, 1 h | The first wait's cap, doubled after each failure, up to `most_ms` |
| `within_ms` | 60 s | How long one try may take; then it is stopped and counts as failed |
| `lease_ms` | 5 min | How long a claimed job is hidden; must be more than `within_ms` |
| `batch` | 8 | Jobs claimed and run at once |
| `idle_ms` | 1 s | The wait between looks at an empty queue |

{% endraw %}
