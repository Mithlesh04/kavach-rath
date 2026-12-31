# rath.App.post

`app.post(pattern, handler, access: Access.SignedIn, status: 200, roles: [], callers: []) -> App<S>` adds a `POST` route answered by a typed handler `fn(P, Ctx<S>) -> R ! E`, where `E` implements `Status`. The input record `P` is filled from the path, the query and a JSON body; `status` is the success status (`201` for something made). A body must be a JSON object sent as `application/json`; a field the record doesn't have is refused. Documented in [guide 2](../../../../docs/guide/02-handlers-and-input.md), [guide 3](../../../../docs/guide/03-errors.md) and the [rath README](../../../../packages/rath/README.md); the rules on input in [decision 0003](../../../../docs/decisions/0003-secure-by-default.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-created-with-201](basic-created-with-201.kav) | basic | positive | A JSON body in, the result back with 201 |
| [edges-the-body-wins-over-the-query](edges-the-body-wins-over-the-query.kav) | edges | positive | a field in body and query: the body's |
| [edges-an-invariant-has-no-field-path](edges-an-invariant-has-no-field-path.kav) | edges | positive | an invariant's problem at path `""`, a wrong type at its field |
| [misuse-a-status-outside-2xx](misuse-a-status-outside-2xx.kav) | misuse | negative | `status: 302` breaks the `require` |
| n/a | forms | | `post` is a method with one form; its named arguments are shown in `inputs` |
| [inputs-status.cases.toml](inputs-status.cases.toml) | inputs | positive, 6 rows | The status left out, a literal, a const, a call, an expression |
| [inputs-places.matrix.toml](inputs-places.matrix.toml) | inputs | matrix | Each field from the body, the query or the path, with and without `status` |
| n/a | nest | | `post` gives an `App`, used only by chaining; see `chain` |
| [chain-create-then-read](chain-create-then-read.kav) | chain | positive | A POST and a GET on one app share its state |
| [../mix-every-method.matrix.toml](../mix-every-method.matrix.toml) | mix | matrix | Every route method, by how the request is signed in |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 7 rows | Field order, spaces and line breaks, empty text, Unicode, the largest Int, a charset |
| [misuse-status-as-text](misuse-status-as-text.kav) | misuse | negative | `status: "201"` |
| [misuse-ready-without-catch](misuse-ready-without-catch.kav) | misuse | negative | `ready()` used without `try` or `catch` |
| [fails-not-json.cases.toml](fails-not-json.cases.toml) | fails | failure, 1 row | A form body sent as JSON is 400 |
| [fails-body-problems.cases.toml](fails-body-problems.cases.toml) | fails | failure, 8 rows | 415 for other content types, 422 for a list or a number, 400 for broken JSON, 422 for broken invariants and `null` |
| [attack-a-smuggled-field-in-a-nested-record](attack-a-smuggled-field-in-a-nested-record.kav) | attack | failure | An unknown field inside a nested record: 422, the handler never runs |
| [attack-bodies-refused.cases.toml](attack-bodies-refused.cases.toml) | attack | failure, 4 rows | Unknown, missing and mistyped fields and an empty body: 422, the handler never runs (mass assignment) |
| [recipes-place-an-order](recipes-place-an-order.kav) | recipes | positive | A signed-in order with 201, and a 409 `OutOfStock` with its data |
| n/a | places | | `post` needs no capability; it is called where an app is built |
| n/a | stages | | no `require` on `post`; what it checks happens in `ready` and `handle` |
