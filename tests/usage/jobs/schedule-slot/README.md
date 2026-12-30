# jobs.schedule.Slot

`pub(out) type Slot { every_ms, offset_ms }`: every `every_ms`, `offset_ms` past each multiple of it. Its fields are private, and its invariants hold `every_ms` from 1,000 to a year and `offset_ms` under it. Outside the jobs package a `Slot` comes only from matching an `Every` schedule that [`schedule.every`](../schedule-every/README.md) made. Documented in [schedule.kav](../../../../packages/jobs/src/schedule.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-taken-out-of-a-schedule](basic-taken-out-of-a-schedule.kav) | basic | positive | a `match` takes it out of an `Every` schedule |
| [forms-only-from-schedule-every](forms-only-from-schedule-every.kav) | forms | positive | two schedules of the same period and offset hold equal slots |
| n/a | layout | | made by the tool from other cases |
| n/a | edges | | its invariants can't be reached from outside: `schedule.every`'s `require` refuses first (its edges are in [schedule-every](../schedule-every/README.md)) |
| [misuse-made-by-name](misuse-made-by-name.kav) | misuse | negative | its fields are private |
| [misuse-a-field-read](misuse-a-field-read.kav) | misuse | negative | its fields can't be read outside the package |
