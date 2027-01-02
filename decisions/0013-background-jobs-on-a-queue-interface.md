---
title: "0013. Background jobs on a queue interface"
nav_order: 13
parent: Decisions
---

{% raw %}
# 0013. Background jobs on a queue interface

- **Status:** Proposed
- **Date:** 2026-11-13

## Context

A request often starts work that shouldn't hold up its answer, or that must happen even when it fails the first time: send a receipt, call a payment provider, resize an image. If the request starts a task, the work is lost when the instance stops. If the request writes to the database and then sends a message, a crash between the two loses the message (or sends one for a write that never committed).

Kavach's durable journal is for agents only (Kavach spec 8.5), so it can't hold an app's jobs. Apps already keep their data in a database; the jobs can live there too, next to the rows they are about.

## Decision

A foundation package, `jobs`, with three parts:

1. **`Queue`, an interface** (Kavach spec 2.15) with eight methods: `add`, `claim`, `finish`, `again`, `retry` and `bury` for the worker, `buried` and `revive` for people looking after the jobs. The package has `MemoryQueue` for tests and single-instance apps. An app with a database implements `Queue` on its own tables (06-orders-pg does it in PostgreSQL), so `jobs` needs no database driver ([decision 0009](0009-general-libraries-in-their-own-repositories.html)).
2. **Typed handlers by kind:** `jobs.handlers().on<Receipt, MailError>("receipt", send_receipt)`. A job's payload is JSON. A payload that doesn't decode is buried at once: trying again can't help. A worker claims only the kinds it has handlers for, so while a new version rolls out, an older instance leaves a new kind's jobs for the newer ones.
3. **A worker,** `jobs.work(queue, handlers, policy)`. It claims due jobs, runs them at once (up to `policy.batch`), each with a time limit (`spawn … within`), and then finishes, retries or buries each one. Retries wait a random time up to an exponential cap (full jitter), and a job is buried after `policy.attempts` tries. A buried job stays, with why, until someone fixes the cause and revives it (`jobs.revive`), with all its tries again.

```kavach
const queue = memory.new()
const _worker = spawn jobs.work(queue, jobs.handlers().on<Receipt, MailError>("receipt", send_receipt))
const _id = try jobs.add(queue, "receipt", Receipt(order: order.id))
```

Claiming takes a **lease**: the job is hidden for `policy.lease_ms`, and comes back if the worker dies before it finishes. So a job runs **at least once**. It may run twice, for example when it outlives its lease, so handlers must be safe to repeat (use the job's id as an idempotency key).

**Keys:** a job added with a `key` is added only when no job with that key is kept (waiting, running or buried); otherwise the add gives the kept job's id. So "one sync per customer" or "one receipt per order" holds however many requests ask.

**Schedules** are jobs that come back. `handlers.every("report", every_ms, make_report)` names a kind that runs every `every_ms`, at multiples of it since the Unix epoch, plus `offset_ms` (so `every_ms: 86_400_000, offset_ms: 7_200_000` runs at 02:00 UTC daily). Each worker adds the schedule's job at start, keyed `every:<kind>`, so there is **one row per schedule** whatever the number of instances or their clocks. A run that succeeds isn't removed: `again` makes the same row due at the next slot. A run that fails is retried; after its last try it is logged (`ScheduledRunFailed`) and the same row is due at the next slot, so a short outage doesn't stop a nightly job for good. Slots missed while nothing ran are not made up: the next run is the next slot after now.

**Cron schedules** use the same one row: `handlers.cron("report", cron"0 9 * * MON-FRI", make_report, zone: z)` runs whenever the expression matches the clocks of zone `z` (UTC when none). The expression is a tagged literal (Kavach spec 10.15), so a mistake, or a date that never comes, is a compile error. Its fields and rules are Vixie cron's, the ones people know: five fields, names for months and weekdays, `@daily` and the other macros, and a day that must match both the day and the weekday fields, or either one when both are given without `*`. Times the clocks skip run when the gap ends; times they repeat run once, as `Zone.moment` resolves them (Kavach spec 14.4).

**Priorities and limits.** `add` takes a priority (-1000 to 1000, 0 by default), and `claim` takes due jobs highest priority first, then longest due. A kind's handler can say `at_once: n`: `claim` gets those limits and never hands out a job of that kind while `n` of them run (claimed, with the lease not over), counting every worker. A queue on a database must count and claim as one step, one claim at a time when there are limits; 06-orders-pg does it in one statement behind a transaction's advisory lock, and the locking `select` checks again that each job is still free. A limit counts running jobs, not a rate: "two at a time", not "ten a minute".

**The outbox pattern** follows when the queue is in the app's database: the app adds the job in the same transaction as the change it is about. Both are kept, or neither is.

## Rejected

- **A schedule run by one elected instance, or by each instance's own timer:** election needs a lease of its own, and timers on several instances run a job once per instance unless their clocks agree. One kept row per schedule needs neither.

- **Spawned tasks only:** lost when the instance stops, and no retries.
- **A queue in Rath tied to PostgreSQL:** it would make Rath depend on `pg`, which [decision 0009](0009-general-libraries-in-their-own-repositories.html) keeps out.
- **A broker (Redis, NATS, a cloud queue) as the default:** one more service to run, and no transaction with the app's data, so no outbox. A broker can still implement `Queue`.
- **Limits as rates** ("ten a minute"): a rate needs a window per kind kept by every queue. A limit on running jobs covers the usual case, a service that takes so many calls at once; a handler that must also keep a rate can wait inside, or fail and be retried.
- **Exactly once:** not possible when work has outside effects (an email sent, then a crash before `finish`). An honest "at least once", with the id to repeat safely, is better than a promise that fails rarely.

## Consequences

- Jobs survive restarts and crashes when the queue is durable, and run on whichever instance is free.
- Apps with a database write one `Queue` implementation, about ten SQL statements; 06-orders-pg is the model to copy, with routes that list and revive buried jobs for an operator.
- Handlers must be safe to repeat. The guide says so, and a job's id is passed with its payload.
- A schedule's job stays when the schedule is removed from the code: no worker claims it any more, and its row can be deleted. A job of a kind no worker runs waits the same way.
- Every instance must run the same handlers, with the same `at_once` limits, and keep its clock in sync (NTP): leases and limits are measured on the claiming worker's clock.

{% endraw %}
