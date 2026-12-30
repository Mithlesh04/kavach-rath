# rath.App.hsts

`app.hsts(seconds: Int = 63_072_000) -> App<S>` tells browsers to use only HTTPS for `seconds` (`strict-transport-security: max-age=…; includeSubDomains` on every answer), for an app whose TLS ends before it, at a load balancer. It also makes cookie sign-in treat an `http://` origin on the app's own host as another site. It `require`s `seconds > 0`. Documented in [guide 5](../../../../docs/guide/05-security.md#https), [decision 0007](../../../../docs/decisions/0007-csrf-by-fetch-metadata.md) and the [rath README](../../../../packages/rath/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-default-two-years](basic-default-two-years.kav) | basic | positive | `hsts()`: two years |
| n/a | forms | | a method with one form; with and without the argument's name are rows of `inputs` |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 4 rows | Named, positional, a variable, an expression |
| n/a | chain | | `hsts` gives the app; every case chains it |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 3 rows | 1 second (the smallest allowed), a day, the largest Int |
| [misuse-not-positive.cases.toml](misuse-not-positive.cases.toml) | misuse | negative, 3 rows | 0, -1 and the smallest Int always break the `require` (7.7) |
| [misuse-seconds-as-text](misuse-seconds-as-text.kav) | misuse | negative | Text where the seconds go |
| [stages-worked-out-zero](stages-worked-out-zero.kav) | stages | failure | 0 worked out while running: a panic, not a compile error |
| [attack-http-origin-same-host](attack-http-origin-same-host.kav) | attack | failure | With `hsts`, an `http://` page on its own host is refused; without, it isn't |
| n/a | fails | | `stages-worked-out-zero` is its one failure |
| n/a | places | | no capability; called where the app is built |
