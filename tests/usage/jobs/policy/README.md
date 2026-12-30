# jobs.Policy

`pub(out) type Policy`: how a worker runs jobs. `attempts` tries in all (default 5, 1 to 100); waits up to `base_ms` doubled after each failure, at most `most_ms` (1 s and 1 h; `base_ms` from 1 to `most_ms`, `most_ms` at most 7 days); `within_ms` for each try (60 s), always less than `lease_ms` (5 min, at most a day); `batch` jobs at once (8, 1 to 1000); `idle_ms` between looks at an empty queue (1 s, 1 ms to 60 s). Its invariants hold these limits. Documented in [guide 10](../../../../docs/guide/10-background-jobs.md#tuning) and [readme jobs](../../../../packages/jobs/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-the-defaults](basic-the-defaults.kav) | basic | positive | `Policy()` holds the documented defaults |
| [forms.cases.toml](forms.cases.toml) | forms | positive, 4 rows | defaults, one field named, several named, `with` |
| n/a | layout | | made by the tool from other cases |
| [places-given-to-work](places-given-to-work.kav) | places | positive | a policy given to `step` decides how many jobs run in one round |
| [edges-limits.cases.toml](edges-limits.cases.toml) | edges | positive, 12 rows | each field at its smallest and largest |
| [edges-past-limits.cases.toml](edges-past-limits.cases.toml) | edges | failure, 11 rows | each field one past its limit breaks an invariant |
| [edges-within-must-be-less-than-the-lease](edges-within-must-be-less-than-the-lease.kav) | edges | failure | a try as long as its lease is refused |
| [fails-made-from-settings](fails-made-from-settings.kav) | fails | failure | `try Policy(...)` turns a broken invariant into an error value |
| [misuse-seconds-for-milliseconds](misuse-seconds-for-milliseconds.kav) | misuse | negative | the fields are whole milliseconds, not `Duration`s |
| [misuse-an-unknown-field](misuse-an-unknown-field.kav) | misuse | negative | there is no `retries` field: it is `attempts` |
| [stages-a-written-value-and-one-worked-out](stages-a-written-value-and-one-worked-out.kav) | stages | failure | `attempts: 0` worked out while running is a panic; see Open questions for the written one |
| [recipes-a-slow-provider](recipes-a-slow-provider.kav) | recipes | positive | a policy for a provider that answers slowly and often fails |
