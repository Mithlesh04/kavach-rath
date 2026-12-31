# rath.StartError

`StartError` is why an app can't start: `BadRoute(error: RouteError)`, `NotARecord(pattern)`, `NoSuchField(pattern, name)`, `NoAuth(pattern)`, `PublicWithRoles(pattern)`, `PublicWithCallers(pattern)`, `BadCors(error: PolicyError)`, `NoSuchRoute(route)`, `Listen(error: NetError)` and `Serve(error: NetError)`. `ready` fails with the first eight; `run` with all of them. Documented in the [rath README](../../../../packages/rath/README.md), [design/architecture.md](../../../../docs/design/architecture.md#start-up-checks) and [decision 0003](../../../../docs/decisions/0003-secure-by-default.md). The checks that make each variant are in [app-ready](../app-ready/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-match-every-variant](basic-match-every-variant.kav) | basic | positive | A `match` over every variant; `NoSuchField` from `ready` |
| [forms.cases.toml](forms.cases.toml) | forms | positive, 5 rows | Each variant with text fields as a literal, fields in either order |
| [forms-nested-errors](forms-nested-errors.kav) | forms | positive | `BadRoute` and `BadCors` holding the router's and the CORS package's errors |
| n/a | forms | | `Listen` and `Serve` hold a `NetError`, which only a failed listener gives (see [app-run](../app-run/README.md)) |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 5 rows | Empty, root, Unicode, a quote, a rest piece; equality |
| [misuse-variant-without-its-type](misuse-variant-without-its-type.kav) | misuse | negative | `NoAuth(…)` without `StartError.` |
| [misuse-match-missing-variants](misuse-match-missing-variants.kav) | misuse | negative | A `match` that misses variants |
| [misuse-wrong-field-name](misuse-wrong-field-name.kav) | misuse | negative | `path:` for `pattern:` |
| n/a | fails | | a value; the failures that make it are in [app-ready](../app-ready/README.md) and [app-run](../app-run/README.md) |
