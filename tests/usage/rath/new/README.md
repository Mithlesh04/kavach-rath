# rath.new

`rath.new() -> App<NoState>` makes a new app with no shared state: its handlers take `ctx: Ctx<NoState>`. It is `rath.app(NoState())`. Documented in the [rath README](../../../../packages/rath/README.md), [guide 1](../../../../docs/guide/01-quick-start.md) and [guide 2](../../../../docs/guide/02-handlers-and-input.md#no-input-no-state).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-app-with-no-state](basic-app-with-no-state.kav) | basic | positive | A public route on a new app |
| n/a | forms | | one form, no arguments; `rath.app(NoState())` is in [app](../app/edges-no-state-record.kav) |
| n/a | inputs | | `new` takes no arguments |
| [nest-in-a-function](nest-in-a-function.kav) | nest | positive | Inside a function that builds the app |
| [../app-get/chain-three-routes-then-ready.kav](../app-get/chain-three-routes-then-ready.kav) | chain | positive | `rath.new()` chained into routes and `ready` |
| [edges-no-routes](edges-no-routes.kav) | edges | positive | No routes: ready, every path a 404 problem |
| [misuse-given-state](misuse-given-state.kav) | misuse | negative | State given to `new` |
| [misuse-handler-with-state](misuse-handler-with-state.kav) | misuse | negative | A `Ctx<Shop>` handler on a `NoState` app |
| n/a | fails | | `new` can't fail |
| n/a | places | | no capability |
| n/a | stages | | no `require`: the same at every stage |
