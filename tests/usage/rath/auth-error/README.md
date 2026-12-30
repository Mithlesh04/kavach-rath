# rath.AuthError

`AuthError = Missing | Invalid(reason: String) | Expired` is why an app's sign-in check refused a request. The check is `fn(Request, S) -> User ! AuthError`, given to `app.auth`; `auth_jwt` and `auth_session` fail with it too. Any of them refuses the request with 401 and `www-authenticate: Bearer`, and the handler never runs. A public route never calls the check. Documented in [guide 5](../../../../docs/guide/05-security.md#sign-in), [guide 3](../../../../docs/guide/03-errors.md#errors-rath-answers-itself) and the [rath README](../../../../packages/rath/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-missing-token](basic-missing-token.kav) | basic | failure | `Missing` when no token came: 401, `Bearer` |
| [forms.cases.toml](forms.cases.toml) | forms | failure, 3 rows | Each variant refuses the same way |
| [edges-reason-never-sent](edges-reason-never-sent.kav) | edges | failure | The reason and the token it names stay out of the answer |
| [edges-public-route-never-asks](edges-public-route-never-asks.kav) | edges | positive | A check that always fails leaves public routes answering |
| [misuse-invalid-without-reason](misuse-invalid-without-reason.kav) | misuse | negative | `Invalid` without its reason |
| [misuse-check-that-cannot-fail](misuse-check-that-cannot-fail.kav) | misuse | negative | `fail AuthError…` in a check with no `!` |
| n/a | attack | | the refusals of bad tokens belong to `App.auth` and its kin; this is the value they fail with |
