# jobs.schedule.Schedule

`pub(out) type Schedule = Every(slot: Slot) | At(when: Cron, zone: Zone?)`: when a scheduled kind runs: `offset_ms` past each multiple of `every_ms`, or when a cron expression matches the clocks of a zone (UTC when none). `Every` comes from [`schedule.every`](../schedule-every/README.md), as its `Slot` can't be made outside the package; `At` can be made with a `cron"…"` literal. Documented in [schedule.kav](../../../../packages/jobs/src/schedule.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-told-apart-by-match](basic-told-apart-by-match.kav) | basic | positive | a `match` says which kind each schedule is |
| [forms-at-with-and-without-a-zone](forms-at-with-and-without-a-zone.kav) | forms | positive | `At` made by name, with a zone and with none |
| n/a | layout | | made by the tool from other cases |
| [edges-the-zone-read-back](edges-the-zone-read-back.kav) | edges | positive | an `At` without a zone holds `none` |
| [misuse-every-made-by-name](misuse-every-made-by-name.kav) | misuse | negative | a `Slot` can't be made outside the package |
| [misuse-at-with-text](misuse-at-with-text.kav) | misuse | negative | `when` is a `Cron`, not text |
