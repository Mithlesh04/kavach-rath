# rath.openapi.response

`openapi.response(title: String, version: String, ops: [Operation]) -> Response` is the OpenAPI 3.1 document of an API, as a 200 JSON answer: each route's path (`/orders/:id` as `/orders/{id}`), its path and query parameters or JSON body, its summary and description, its success answer under its status, the problem answer listing its error codes, and the bearer requirement on routes that need sign-in. `app.docs(path)` serves it at `path/openapi.json`. Documented in [openapi.kav](../../../../packages/rath/src/openapi.kav), [guide 4](../../../../docs/guide/04-api-docs.md) and [decision 0005](../../../../docs/decisions/0005-api-docs-from-types.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-an-empty-api](basic-an-empty-api.kav) | basic | positive | Status, `openapi: 3.1.0`, title and version |
| n/a | forms | | A function: one way to call it |
| n/a | layout | | Made by the tool from other cases |
| [inputs-patterns.cases.toml](inputs-patterns.cases.toml) | inputs | positive, 5 rows | `:name` and `*name` shown as `{name}` |
| [inputs-body-or-query.cases.toml](inputs-body-or-query.cases.toml) | inputs | positive, 5 rows | Query parameters for GET and DELETE, a body for POST, PUT, PATCH |
| [inputs-public-or-signed-in.matrix.toml](inputs-public-or-signed-in.matrix.toml) | inputs | positive, 5 × 2 full | `security` empty when public, bearer otherwise |
| [inputs-summary-and-description.cases.toml](inputs-summary-and-description.cases.toml) | inputs | positive, 3 rows | Summary and description, when there are |
| n/a | types | | Takes one set of types |
| n/a | nest | | The chain case reads it inside one expression |
| [chain-body-to-paths](chain-body-to-paths.kav) | chain | positive | Body, parse, paths, count |
| n/a | places | | Pure: no capability, so no place differs |
| [mix-error-codes-and-status](mix-error-codes-and-status.kav) | mix | positive | The status and the error type's codes |
| [edges-two-methods-one-path](edges-two-methods-one-path.kav) | edges | positive | Two methods under one path |
| [edges-a-unicode-title](edges-a-unicode-title.kav) | edges | positive | A title outside ASCII |
| [misuse-routes-as-patterns](misuse-routes-as-patterns.kav) | misuse | negative | Patterns instead of Operations |
| [misuse-version-as-a-number](misuse-version-as-a-number.kav) | misuse | negative | A number for the version |
| n/a | fails | | It never fails |
| n/a | attack | | It enforces no security rule; the docs need sign-in through `App.docs` |
