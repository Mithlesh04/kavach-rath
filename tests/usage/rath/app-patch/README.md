# rath.App.patch

`app.patch(pattern, handler, access: Access.SignedIn, roles: [], callers: []) -> App<S>` adds a `PATCH` route answered by a typed handler `fn(P, Ctx<S>) -> R ! E`; it answers 200. A change that may leave fields out gives them defaults or makes them optional (`qty: Int? = none`), as [guide 2](../../../../docs/guide/02-handlers-and-input.md) shows; a field the record doesn't have is still refused. Listed in the [rath README](../../../../packages/rath/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-change-one-field](basic-change-one-field.kav) | basic | positive | One field sent; the others are `none` |
| n/a | forms | | `patch` is a method with one form |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 5 rows | No body, an empty object, one field, both, a field from the query |
| n/a | nest | | `patch` gives an `App`; nesting is shown in [app-put](../app-put/README.md) |
| n/a | chain | | `patch` chains as the other methods do; see [recipes-mark-a-task-done](recipes-mark-a-task-done.kav) |
| [../mix-every-method.matrix.toml](../mix-every-method.matrix.toml) | mix | matrix | Every route method, by how the request is signed in |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 5 rows | An optional given 0, empty text, `false`, an empty list, the largest Int: given, not `none` |
| [misuse-context-of-another-state](misuse-context-of-another-state.kav) | misuse | negative | A `Ctx<Shop>` handler on an app of `NoState` |
| n/a | fails | | bad bodies fail on every method alike: see [app-post](../app-post/README.md) |
| [attack-mass-assignment.cases.toml](attack-mass-assignment.cases.toml) | attack | failure, 6 rows | `is_admin`, `owner`, `price`, `status`, `roles` and `Qty` sent with a change: 422 |
| [recipes-mark-a-task-done](recipes-mark-a-task-done.kav) | recipes | positive | Mark a task done; an unknown one is 404; the list keeps the change |
| n/a | places | | `patch` needs no capability |
| n/a | stages | | no `require` on `patch` |
