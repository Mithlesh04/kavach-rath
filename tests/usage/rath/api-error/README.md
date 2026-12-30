# rath.ApiError

`type ApiError = BadRequest(reason: String) | Unauthorized | Forbidden | NotFound | Conflict(reason: String) | Unavailable` is Rath's ready-made error type, for handlers that need none of their own. It implements [`Status`](../status/README.md): 400, 401, 403, 404, 409 and 503. A handler's `ApiError` is answered as a problem whose `code` is the variant's name and whose `data` holds its `reason`; the 503 carries no data. Documented in [guide 3](../../../../docs/guide/03-errors.md#ready-made-errors) and the [rath README](../../../../packages/rath/README.md); the statuses are in [src/lib.kav](../../../../packages/rath/src/lib.kav) (see Open questions in the [group README](../README.md#open-questions)).

| Case | Category | Check | About |
|---|---|---|---|
| [basic.cases.toml](basic.cases.toml) | basic | positive, 6 rows | Each variant's status and code |
| [forms.cases.toml](forms.cases.toml) | forms | positive, 7 rows | Each variant written and printed; a reason from a template |
| [forms-match-and-compare](forms-match-and-compare.kav) | forms | positive | Caught in a test, compared with `==` and matched |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 5 rows | Empty, Unicode, brace-like, HTML-like and long reasons sent as given |
| [edges-server-error-has-no-data](edges-server-error-has-no-data.kav) | edges | positive | `Unavailable`: 503, no data, no detail |
| [recipes-sign-up-conflict](recipes-sign-up-conflict.kav) | recipes | positive | A taken email is a 409 `Conflict` with its reason |
| [misuse-reason-on-not-found](misuse-reason-on-not-found.kav) | misuse | negative | A reason given to `NotFound` |
| [misuse-bad-request-without-reason](misuse-bad-request-without-reason.kav) | misuse | negative | `BadRequest` without its reason |
| [misuse-variant-without-its-type](misuse-variant-without-its-type.kav) | misuse | negative | `NotFound` written without `ApiError.` |
| n/a | fails | | Making one can't fail; failing with one is every case above |
| n/a | attack | | A 5xx hides its data: [edges-server-error-has-no-data](edges-server-error-has-no-data.kav) |
