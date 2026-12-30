# rath.App.ready

`app.ready() -> App<S> ! StartError` checks every rule of an app and builds its routes. It fails when two routes clash or name one piece differently, a pattern is bad, a path names a piece the input record has no field for, a route needs sign-in in an app with no `auth`, a public route names `roles` or `callers`, or the CORS policy is unsafe. `run` calls it; tests call it and then `handle`. Documented in [design/architecture.md](../../../../docs/design/architecture.md#start-up-checks), [guide 8](../../../../docs/guide/08-testing.md#testing-the-whole-app), [decision 0003](../../../../docs/decisions/0003-secure-by-default.md) and the [router README](../../../../packages/router/README.md#refused-when-added).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-routes-and-auth](basic-routes-and-auth.kav) | basic | positive | Sound routes with an auth check: ready, then answered |
| n/a | forms | | a method with one form and no arguments |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 11 rows | Apps that start: no routes, every method on one path, fixed text beside a piece, rest pieces, roles and callers on signed-in routes |
| [chain-match-the-start-error](chain-match-the-start-error.kav) | chain | positive | The error feeds a `match` on `StartError` |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 6 rows | The built routes: fixed text first, fallback to a piece, rest pieces, HEAD taking GET |
| [misuse-without-catch](misuse-without-catch.kav) | misuse | negative | The result used without `try` or `catch` |
| [misuse-with-an-argument](misuse-with-an-argument.kav) | misuse | negative | An address given to `ready` |
| [fails-bad-routes.cases.toml](fails-bad-routes.cases.toml) | fails | failure, 14 rows | Every `RouteError`, public routes with roles or callers, no auth, three unsafe CORS policies |
| [fails-typed-routes.cases.toml](fails-typed-routes.cases.toml) | fails | failure, 5 rows | Path pieces the input record has no field for; no auth; roles on a public typed route |
| n/a | attack | | `ready` checks the app's own code, not requests; attacks are in [app-handle](../app-handle/README.md) |
| n/a | places | | no capability; it is called where an app is built, and by `run` ([app-run](../app-run/README.md)) |
| n/a | stages | | no `require`; every check is made while running, when `ready` is called |
