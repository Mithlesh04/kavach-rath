# rath.App.put

`app.put(pattern, handler, access: Access.SignedIn, roles: [], callers: []) -> App<S>` adds a `PUT` route answered by a typed handler `fn(P, Ctx<S>) -> R ! E`; it answers 200. The input is filled from the path, the query and a JSON body, and a body field the path also gives must have the path's value. Documented in [guide 2](../../../../docs/guide/02-handlers-and-input.md) and the [rath README](../../../../packages/rath/README.md); the rule against contradicting the path in [decision 0003](../../../../docs/decisions/0003-secure-by-default.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-replace-by-id](basic-replace-by-id.kav) | basic | positive | The id from the path, the rest from the body |
| n/a | forms | | `put` is a method with one form |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 5 rows | No piece, one, two, a rest piece, a text id |
| [nest-route-in-an-if](nest-route-in-an-if.kav) | nest | positive | `put` inside an `if`; left out, the path answers 405 with `allow: GET` |
| n/a | chain | | `put` chains as `get` does: see [app-get](../app-get/README.md) and [app-post](../app-post/README.md) |
| [../mix-every-method.matrix.toml](../mix-every-method.matrix.toml) | mix | matrix | Every route method, by how the request is signed in |
| [edges-body-agrees-with-path](edges-body-agrees-with-path.kav) | edges | positive | A body giving the path's own value is taken |
| [misuse-status-on-put](misuse-status-on-put.kav) | misuse | negative | `status:` is not a parameter of `put` |
| [misuse-pattern-as-number](misuse-pattern-as-number.kav) | misuse | negative | A number where the pattern goes |
| n/a | fails | | bad bodies fail on every method alike: see [app-post](../app-post/README.md) |
| [attack-path-contradicted.cases.toml](attack-path-contradicted.cases.toml) | attack | failure, 5 rows | A body that gives the path's field another value: 422, the handler never runs |
| [recipes-replace-own-profile](recipes-replace-own-profile.kav) | recipes | positive | A user replaces their own profile; another's is 404 |
| n/a | places | | `put` needs no capability |
| n/a | stages | | no `require` on `put` |
