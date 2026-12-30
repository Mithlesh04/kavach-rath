# rath.Status

`interface Status { fn status(self) -> Int }` is what every handler's error type implements: the HTTP status each error means. Write it with a `match`, so a new variant without a status doesn't compile. Rath answers the error as a problem with that status, the variant's name as `code`, and, below 500, its fields as `data`; a 5xx answer never carries `data`. Documented in [guide 3](../../../../docs/guide/03-errors.md) and the [rath README](../../../../packages/rath/README.md). The ready-made [`ApiError`](../api-error/README.md) implements it.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-own-error-type](basic-own-error-type.kav) | basic | positive | A handler's `OutOfStock` answered 409 with its code and data |
| [forms-called-directly](forms-called-directly.kav) | forms | positive | `status()` called on each variant |
| [forms-one-status-for-all](forms-one-status-for-all.kav) | forms | positive | One status for every variant; a 500 names the variant, keeps its fields |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 6 rows | 400, 422, 499 send `data`; 500, 503, 599 don't |
| [misuse-variant-without-a-status](misuse-variant-without-a-status.kav) | misuse | negative | A variant the match misses |
| [misuse-status-as-text](misuse-status-as-text.kav) | misuse | negative | `status` giving text |
| [../app-get/misuse-error-without-status](../app-get/misuse-error-without-status.kav) | misuse | negative | An error type without `Status` given to a route |
| n/a | fails | | Implementing it can't fail; a status outside 400 to 599 is an open question ([README](../README.md#open-questions)) |
| n/a | attack | | What a 5xx hides is shown in `forms-one-status-for-all` and `edges` |
