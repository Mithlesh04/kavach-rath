# rath.App.delete

`app.delete(pattern, handler, access: Access.SignedIn, roles: [], callers: []) -> App<S>` adds a `DELETE` route answered by a typed handler `fn(P, Ctx<S>) -> R ! E`; it answers 200. Its input usually comes from the path, and from the query as for `GET` ([guide 4](../../../../docs/guide/04-api-docs.md) documents query parameters for both). Documented in [guide 2](../../../../docs/guide/02-handlers-and-input.md), [guide 5](../../../../docs/guide/05-security.md) (roles) and the [rath README](../../../../packages/rath/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-cancel-by-id](basic-cancel-by-id.kav) | basic | positive | The id from the path, the result with 200 |
| n/a | forms | | `delete` is a method with one form |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 5 rows | A path piece, a query flag given and left out, a repeated query value, a rest piece |
| n/a | nest | | `delete` gives an `App`; nesting is shown in [app-put](../app-put/README.md) |
| [chain-create-delete-read](chain-create-delete-read.kav) | chain | positive | Made, deleted, then 404 |
| [../mix-every-method.matrix.toml](../mix-every-method.matrix.toml) | mix | matrix | Every route method, by how the request is signed in |
| [edges-no-input](edges-no-input.kav) | edges | positive | `NoInput`, with a query it ignores |
| [misuse-handler-called](misuse-handler-called.kav) | misuse | negative | The handler called in place instead of passed |
| [fails-wrong-method.cases.toml](fails-wrong-method.cases.toml) | fails | failure, 4 rows | Another method on the path: 405 with `allow` |
| n/a | attack | | the attacks on every route (paths, bodies, sign-in) are in [app-get](../app-get/README.md), [app-post](../app-post/README.md) and the matrix |
| [recipes-admin-only-removal](recipes-admin-only-removal.kav) | recipes | positive | `roles: ["admin"]`: 200, 403 and 401 |
| n/a | places | | `delete` needs no capability |
| n/a | stages | | no `require` on `delete` |
