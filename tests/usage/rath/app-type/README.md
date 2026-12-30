# rath.App

`App<S>` is a web app being put together, with `S` its shared state. It is made by `rath.new()` or `rath.app(state)`; each route and setting method gives a new `App` back, so an app is one chain a reviewer reads in one place. Its fields are Rath's own. `ready` checks it, `handle` answers one request, `run` serves it. A whole app, with routes, sign-in and limits, is a case of this folder. The function `rath.app` shares the name, so this folder is `app-type` and the function's is [app](../app/README.md) ([format.md](../../format.md#where-a-case-goes)). Documented in the [rath README](../../../../packages/rath/README.md), [guide 2](../../../../docs/guide/02-handlers-and-input.md) and [design/architecture.md](../../../../docs/design/architecture.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-an-app-value](basic-an-app-value.kav) | basic | positive | Made, given a route, kept as `App<NoState>`, readied, asked |
| [forms.cases.toml](forms.cases.toml) | forms | positive, 5 rows | One chain, `rath.app(NoState())`, step by step with `let`, chosen by a setting, with its type written |
| [edges-a-copy-keeps-its-routes](edges-a-copy-keeps-its-routes.kav) | edges | positive | Adding a route gives a new app; the old one is unchanged |
| [edges-one-handler-two-paths](edges-one-handler-two-paths.kav) | edges | positive | One handler on two paths and two methods |
| [misuse-record-literal](misuse-record-literal.kav) | misuse | negative | `App(…)` written as a record |
| [misuse-reading-its-state](misuse-reading-its-state.kav) | misuse | negative | `app.state` read from outside |
| [recipes-corner-shop](recipes-corner-shop.kav) | recipes | positive | A whole shop: sign-in, a public route, typed errors, roles, a rate limit, CORS |
| n/a | fails | | building an app can't fail; `ready` and `run` fail, in their own folders |
