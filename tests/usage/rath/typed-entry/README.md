# rath.typed.entry

`typed.entry<P, R, E, S>(method, pattern, handler, public, status, roles: []) -> Entry<S>` (module `rath.typed`) makes the route for a typed handler `fn(P, Ctx<S>) -> R ! E`: a plain function that gathers and checks the input, runs the handler and answers, plus an `Operation` describing it from the schemas of `P`, `R` and `E`. It is what `get`, `post` and the others call; an app takes the entry with `with_route`. Documented in the [rath README](../../../../packages/rath/README.md), [design/architecture.md](../../../../docs/design/architecture.md#typed-handlers) and, for the summary, [guide 4](../../../../docs/guide/04-api-docs.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-make-a-route](basic-make-a-route.kav) | basic | positive | An entry's method, pattern, public flag and status |
| n/a | forms | | one form; arguments by place and by name are in `inputs` |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 5 rows | By place, named, with one and two roles, the method from a const |
| [nest-summary-in-a-print](nest-summary-in-a-print.kav) | nest | positive | The entry read in place, inside `print` |
| [chain-entry-into-an-app](chain-entry-into-an-app.kav) | chain | positive | Into `with_route`, `ready` and `handle`: a good id, and a 422 |
| [edges-summary-from-the-doc-comment](edges-summary-from-the-doc-comment.kav) | edges | positive | Summary and description from `///`; none for a bare function or a lambda |
| [misuse-status-left-out](misuse-status-left-out.kav) | misuse | negative | No default for `status` |
| [misuse-type-arguments-not-the-handlers](misuse-type-arguments-not-the-handlers.kav) | misuse | negative | `P` that isn't the handler's input |
| n/a | fails | | `entry` builds a value and can't fail; what fails at start is in [app-with-route](../app-with-route/README.md) |
| n/a | attack | | the entry's checks run inside `handle`; attacks are in [app-get](../app-get/README.md) and [app-post](../app-post/README.md) |
| n/a | places | | no capability |
| n/a | stages | | no `require` |
