# rath.App.with_route

`app.with_route(e: Entry<S>) -> App<S>` gives the app a route built by hand, usually with `rath.typed.entry<P, R, E, S>(…)`. It is what `get`, `post`, `serve` and `raw` call. The entry goes through the same start-up checks in `ready` as every route. Documented in the [rath README](../../../../packages/rath/README.md) and [design/architecture.md](../../../../docs/design/architecture.md#start-up-checks).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-add-an-entry](basic-add-an-entry.kav) | basic | positive | A `typed.entry` added and answered with 201 |
| n/a | forms | | `with_route` is a method with one form |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 3 rows | The entry inline, from a const, from a function |
| n/a | nest | | `with_route` gives an `App`; used by chaining |
| [chain-entries-and-methods](chain-entries-and-methods.kav) | chain | positive | With `get` in one chain |
| [edges-entry-with-callers](edges-entry-with-callers.kav) | edges | positive | An entry changed `with { callers: … }`: 200 and 403 |
| [misuse-entry-of-another-state](misuse-entry-of-another-state.kav) | misuse | negative | An `Entry<Shop>` given to an app of `NoState` |
| [fails-start-refused.cases.toml](fails-start-refused.cases.toml) | fails | failure, 4 rows | A piece not in the input, no `auth`, public with roles, a clash: `ready` fails |
| n/a | attack | | the entry's checks run in `handle`; see [app-get](../app-get/README.md) and [app-post](../app-post/README.md) |
| n/a | recipes | | building routes by hand is shown in [entry](../typed-entry/README.md) |
| n/a | places | | no capability |
| n/a | stages | | no `require` |
