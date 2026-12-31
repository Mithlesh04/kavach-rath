# rath.App.get

`app.get(pattern, handler, access: Access.SignedIn, roles: [], callers: []) -> App<S>` adds a `GET` route answered by a typed handler `fn(P, Ctx<S>) -> R ! E`, where `E` implements `Status`. The input record `P` is filled from the path, the query and a JSON body; the result `R` goes out as JSON with status 200. The route needs sign-in unless `access: Access.Public`; with `roles`, the user needs one of them. Documented in [guide 1](../../../../docs/guide/01-quick-start.md), [guide 2](../../../../docs/guide/02-handlers-and-input.md) and the [rath README](../../../../packages/rath/README.md); patterns in [decision 0004](../../../../docs/decisions/0004-route-patterns-with-colon.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-public-route](basic-public-route.kav) | basic | positive | A public route answers `/` with its result as JSON |
| n/a | forms | | `get` is a method with one form; its named arguments are shown in `inputs` and `mix` |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 7 rows | Fields from the query: text, numbers, repeated values as a list, unknown names ignored |
| [inputs-path.cases.toml](inputs-path.cases.toml) | inputs | positive, 10 rows | Fields from `:name` and `*name` pieces, each JSON type, decoded |
| n/a | nest | | `get` gives an `App`, used only by chaining; see `chain` |
| [chain-three-routes-then-ready](chain-three-routes-then-ready.kav) | chain | positive | Three routes chained, then `ready`, each path answered by its own handler |
| [mix-roles.cases.toml](mix-roles.cases.toml) | mix | positive, 9 rows | Route roles against the user's roles: one needed, matched exactly; no token is 401 |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 9 rows | The largest and smallest Int, Unicode, an empty query, a fragment |
| [misuse-handler-without-context](misuse-handler-without-context.kav) | misuse | negative | A handler that takes no context |
| [misuse-error-without-status](misuse-error-without-status.kav) | misuse | negative | An error type that doesn't implement `Status` |
| [misuse-status-on-get](misuse-status-on-get.kav) | misuse | negative | `status:` is not a parameter of `get` |
| [fails-bad-piece.cases.toml](fails-bad-piece.cases.toml) | fails | failure, 6 rows | A piece that isn't the field's type is a 422 before the handler runs |
| [attack-path-tricks.cases.toml](attack-path-tricks.cases.toml) | attack | failure, 6 rows | `..`, encoded `..`, `%2F`, `%5C`, a byte 0 and `//` refused with 400 |
| [recipes-product-lookup](recipes-product-lookup.kav) | recipes | positive | A catalogue: a known product, and a 404 `NotFound` for an unknown one |
| [../mix-every-method.matrix.toml](../mix-every-method.matrix.toml) | mix | matrix | Every route method, by how the request is signed in |
| n/a | places | | `get` needs no capability; it is called where an app is built |
| n/a | stages | | no `require` on `get`; a bad pattern is found by `ready` (see [app-ready](../app-ready/README.md)) |
