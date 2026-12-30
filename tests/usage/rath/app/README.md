# rath.app

`rath.app<S>(state: S) -> App<S>` makes a new app whose handlers and auth check reach `state` (a database pool, clients, settings) as `ctx.state`. Requests run on every core, so state that changes is a Kavach `Shared` value. Documented in the [rath README](../../../../packages/rath/README.md), [guide 2](../../../../docs/guide/02-handlers-and-input.md) and [design/architecture.md](../../../../docs/design/architecture.md#shared-state).

The type `rath.App` shares this name, so its folder is [app-type](../app-type/README.md) (format.md: a type and a function with the same name).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-state-reaches-handlers](basic-state-reaches-handlers.kav) | basic | positive | The state's name in a handler's answer |
| n/a | forms | | one form: `rath.app(state)`; the named form is a row of `inputs` |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 6 rows | A literal, defaults filled in, a variable, a call, `with`, the argument named |
| [types.cases.toml](types.cases.toml) | types | positive, 6 rows | Int, String, Bool, lists, Decimal as state |
| [chain-state-auth-routes](chain-state-auth-routes.kav) | chain | positive | Chained into `auth` and a route; the auth check reads the state too |
| [mix-shared-counter](mix-shared-counter.kav) | mix | positive | A `Shared` counter in the state, counted across requests |
| [edges-no-state-record](edges-no-state-record.kav) | edges | positive | `rath.app(NoState())` answers as `rath.new()` does |
| [misuse-handler-for-another-state](misuse-handler-for-another-state.kav) | misuse | negative | A `Ctx<NoState>` handler in an app of `Shop` |
| [misuse-without-state](misuse-without-state.kav) | misuse | negative | `rath.app()` with no state |
| n/a | fails | | `app` can't fail: it builds a value |
| n/a | places | | no capability |
| n/a | stages | | no `require`: the same at every stage |
