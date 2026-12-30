# jobs.ScheduledRunFailed

`pub(out) type ScheduledRunFailed: LogEvent { kind, id, error }`: a scheduled run failed its last try. It is logged at the `error` level, and the schedule goes on at its next slot: a short outage doesn't stop a nightly job for good. Documented in [guide 10](../../../../docs/guide/10-background-jobs.md#jobs-on-a-schedule) and [decision 0013](../../../../docs/decisions/0013-background-jobs-on-a-queue-interface.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-logged-as-an-error](basic-logged-as-an-error.kav) | basic | positive | the line written when a scheduled run fails its last try |
| [forms-made-by-name](forms-made-by-name.kav) | forms | positive | made with its fields named, and printed |
| n/a | layout | | made by the tool from other cases |
| [edges-the-schedule-goes-on](edges-the-schedule-goes-on.kav) | edges | positive | the failure is logged, not buried: the one job is still waiting |
| [misuse-logged-as-text](misuse-logged-as-text.kav) | misuse | negative | a log event is a record, not a string |
