# rath.NoInput

`type NoInput {}` is the input of a handler that needs none: `fn health(_: NoInput, ctx: Ctx<S>)`. It has no fields, so a query's names are ignored, while any body field is unknown and refused, and a path piece has no field to fill. Documented in [guide 2](../../../../docs/guide/02-handlers-and-input.md#no-input-no-state) and the [rath README](../../../../packages/rath/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-health-route](basic-health-route.kav) | basic | positive | A health route with no input |
| [forms-called-directly](forms-called-directly.kav) | forms | positive | `NoInput()` written, compared, passed in a test |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 3 rows | No body, `{}`, an unknown query name |
| [fails-path-piece-with-no-field](fails-path-piece-with-no-field.kav) | fails | failure | `/orders/:id` with NoInput: `NoSuchField` at start |
| [misuse-given-a-field](misuse-given-a-field.kav) | misuse | negative | `NoInput(note: …)` |
| [attack-mass-assignment](attack-mass-assignment.kav) | attack | failure | `is_admin` in the body refused with 422 |
