# rath.signin.max_session

`signin.max_session` is the longest a session lasts, in seconds: `34_560_000`, 400 days, the most browsers keep a cookie. `session_cookie`, `rath.session_cookie` and `app.auth_oidc(seconds:)` require `seconds <= max_session`. Documented in [signin.kav](../../../../packages/rath/src/signin.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-four-hundred-days](basic-four-hundred-days.kav) | basic | positive | Its value, and in days |
| n/a | forms | | A constant: one way to name it |
| [nest-in-a-contract](nest-in-a-contract.kav) | nest | positive | In an app's own `require` |
| [edges-at-the-limit](edges-at-the-limit.kav) | edges | positive | A cookie of exactly `max_session` |
| [edges-one-past-the-limit](edges-one-past-the-limit.kav) | edges | failure | One second more: a contract panic |
| [misuse-change-it](misuse-change-it.kav) | misuse | negative | Given a new value |
