# client.Retry

`client.Retry { attempts: Int = 1, base_ms: Int = 50, max_ms: Int = 2_000 }`: how to retry a call: `attempts` in all (1: no retry), waiting a random time up to `base_ms` doubled after each failure, at most `max_ms` (full jitter). `invariant attempts >= 1 and attempts <= 10`, `invariant base_ms >= 1 and base_ms <= max_ms and max_ms <= 60_000`. Documented in [the client README](../../../../packages/client/README.md) and [packages/client/src/lib.kav](../../../../packages/client/src/lib.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-no-retry-by-default](basic-no-retry-by-default.kav) | basic | positive | the defaults |
| [forms-given-and-changed](forms-given-and-changed.kav) | forms | positive | one field, every field, `with` |
| n/a | layout | | made by the tool from other cases |
| [edges-limits.cases.toml](edges-limits.cases.toml) | edges | positive, 5 rows | 1 and 10 attempts, base 1, base equal to the cap, a 60 s cap |
| [edges-limits-past.cases.toml](edges-limits-past.cases.toml) | edges | failure, 5 rows | 0 and 11 attempts, base 0, base past the cap, cap past 60 s |
| [fails-from-settings](fails-from-settings.kav) | fails | failure | `try` gives an `InvariantError` |
| [misuse-attempts-as-text](misuse-attempts-as-text.kav) | misuse | negative | text for a number |
