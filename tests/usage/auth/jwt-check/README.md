# auth.jwt.Check

`jwt.Check`: what a token must satisfy: `issuer`, `audience`, `now` (seconds since 1970) and `leeway` (30 seconds by default). `invariant not issuer.is_empty() and not audience.is_empty()`, so neither check can be skipped by accident; `invariant leeway >= 0 and leeway <= 300`. Documented in [the auth README](../../../../packages/auth/README.md#signed-tokens-authjwt) and [packages/auth/src/jwt.kav](../../../../packages/auth/src/jwt.kav). How the leeway changes `verify`'s answers: `jwt-verify/edges-time.cases.toml`.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-issuer-audience-now](basic-issuer-audience-now.kav) | basic | positive | three fields and the default leeway |
| [forms-leeway-given-or-changed](forms-leeway-given-or-changed.kav) | forms | positive | a leeway given; `with` |
| n/a | layout | | made by the tool from other cases |
| [edges-leeway.cases.toml](edges-leeway.cases.toml) | edges | positive, 4 rows | 0, 1, 299, 300 |
| [edges-leeway-past.cases.toml](edges-leeway-past.cases.toml) | edges | failure, 3 rows | 301, an hour, -1: the invariant panics |
| [fails-empty-names-from-settings.cases.toml](fails-empty-names-from-settings.cases.toml) | fails | failure, 3 rows | `try` turns a broken invariant into an `InvariantError` |
| [misuse-empty-audience](misuse-empty-audience.kav) | misuse | failure | an empty audience: the invariant panics |
| [misuse-no-time](misuse-no-time.kav) | misuse | negative | `now` left out |
