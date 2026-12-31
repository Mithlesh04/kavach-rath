# ratelimit.Limit

`Limit { requests: Int, window_ms: Int, burst: Int }`: how fast a client may go. A client may make `burst` requests at once, and gets `requests` more every `window_ms`. Its invariants bound every field: `requests` and `burst` from 1 to 1,000,000, `window_ms` from 1 to 86,400,000 (a day). Documented in [the package README](../../../../packages/ratelimit/README.md) and [guide 5](../../../../docs/guide/05-security.md#rate-limits).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-hundred-a-minute](basic-a-hundred-a-minute.kav) | basic | positive | 100 a minute, 20 at once |
| [forms.cases.toml](forms.cases.toml) | forms | positive, 4 rows | qualified, imported, fields in another order, `with` |
| n/a | layout | | made by the tool from other cases |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 5 rows | smallest and largest values, one under the largest |
| [edges-past.cases.toml](edges-past.cases.toml) | edges | failure, 7 rows | zero, negative and one past the largest: the invariant panics |
| [fails-limit-from-settings](fails-limit-from-settings.kav) | fails | failure | `try Limit(...)` refuses a bad setting with an `InvariantError` |
| [misuse-missing-burst](misuse-missing-burst.kav) | misuse | negative | `burst` has no default |
| [misuse-requests-as-text](misuse-requests-as-text.kav) | misuse | negative | text where a number goes |
| [misuse-change-a-const-limit](misuse-change-a-const-limit.kav) | misuse | negative | a `const` limit can't be changed |
| [recipes-limit-per-plan](recipes-limit-per-plan.kav) | recipes | positive | a limit per plan, described by its policy header |
| [stages-a-written-zero](stages-a-written-zero.kav) | stages | negative | a written `requests: 0` is refused while compiling |
| n/a | attack | | the type holds numbers only; the limits are enforced by `take` ([take](../take/README.md)) |
