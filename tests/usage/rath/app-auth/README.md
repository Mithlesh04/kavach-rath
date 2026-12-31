# rath.App.auth

`app.auth(check: fn(Request, S) -> User ! AuthError) -> App<S>` gives the app the one function that decides who a request is from. Every route that isn't `access: Access.Public` runs it before the handler; a failure is a 401 with `www-authenticate: Bearer`, and the handler never runs. Documented in [guide 5](../../../../docs/guide/05-security.md#sign-in), [decision 0003](../../../../docs/decisions/0003-secure-by-default.md) and the [rath README](../../../../packages/rath/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-token-check](basic-token-check.kav) | basic | positive | A fake token check; the handler sees the user it found |
| [edges-the-last-auth-counts](edges-the-last-auth-counts.kav) | edges | positive | `auth` twice: the last counts |
| n/a | forms | | a method with one form |
| [inputs-lambda](inputs-lambda.kav) | inputs | positive | The check as a lambda calling a function with `try` |
| [inputs-check-reads-state](inputs-check-reads-state.kav) | inputs | positive | The check looks the token up in the app's state |
| [chain-auth-then-routes](chain-auth-then-routes.kav) | chain | positive | Routes chained after `auth` all need sign-in; the public one doesn't |
| [edges-public-route-ignores-token](edges-public-route-ignores-token.kav) | edges | positive | A public route sees nobody signed in, even with a token |
| [edges-signed-in-answer-not-cached](edges-signed-in-answer-not-cached.kav) | edges | positive | `cache-control: no-store` only on signed-in answers |
| [misuse-check-without-state](misuse-check-without-state.kav) | misuse | negative | A check without the state parameter |
| [misuse-state-of-another-type](misuse-state-of-another-type.kav) | misuse | negative | A check for `NoState` in an app with a `Store` |
| [misuse-check-gives-text](misuse-check-gives-text.kav) | misuse | negative | A check that gives text, not a `User` |
| [fails-each-auth-error.cases.toml](fails-each-auth-error.cases.toml) | fails | failure, 3 rows | `Missing`, `Invalid` and `Expired` are each a 401 with `www-authenticate: Bearer` |
| [attack-bad-tokens.cases.toml](attack-bad-tokens.cases.toml) | attack | failure, 4 rows | No token, an unknown one, another scheme, an empty bearer: 401, the handler never runs |
| [../mix-every-method.matrix.toml](../mix-every-method.matrix.toml) | mix | matrix | Every route method, by how the request is signed in |
| n/a | places | | `auth` needs no capability; it is called where an app is built |
| n/a | stages | | no `require`; routes that need sign-in without any `auth` are refused by `ready` (see [app-ready](../app-ready/README.md)) |
