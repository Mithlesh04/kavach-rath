# rath.App.run

`app.run(address) ! StartError uses Net` serves the app at `address` (`"0.0.0.0:8080"`) until the program is stopped, and finishes the requests under way on a stop signal. It calls `ready` first, so every start-up rule is checked before it listens; over TLS (`app.tls`) it serves HTTP/2 or HTTP/1.1. Documented in [guide 1](../../../../docs/guide/01-quick-start.md), [design/architecture.md](../../../../docs/design/architecture.md#start-up-checks) and the [rath README](../../../../packages/rath/README.md).

Every case here except one fails before listening, so it opens no port. A case that really listens says `Needs: net` and runs only in a throwaway container.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-start-error-before-listening](basic-start-error-before-listening.kav) | basic | failure | A signed-in route and no auth: `NoAuth`, before listening |
| n/a | forms | | a method with one form |
| [inputs-addresses.cases.toml](inputs-addresses.cases.toml) | inputs | failure, 5 rows | The address as IPv4, any port, IPv6, a const, a template: the start is refused first |
| [chain-setup-then-run](chain-setup-then-run.kav) | chain | failure | `run` ends the chain; an unsafe CORS policy in it is `BadCors` |
| [places-in-a-function-with-try](places-in-a-function-with-try.kav) | places | failure | In a function `! StartError uses Net`, with `try` |
| [places-in-a-test](places-in-a-test.kav) | places | positive | In a `test` that uses Net |
| [places-in-a-task](places-in-a-task.kav) | places | failure | In a spawned task; `wait` gives the error |
| [basic-start-error-before-listening](basic-start-error-before-listening.kav) | places | failure | In `main` (the basic case) |
| n/a | places | | in a handler: a handler answers one request and never serves an app |
| [edges-address-that-cannot-be-listened-on](edges-address-that-cannot-be-listened-on.kav) | edges | failure | `256.0.0.1`: `StartError.Listen` (needs net) |
| [misuse-without-uses-net](misuse-without-uses-net.kav) | misuse | negative | A `pub fn` without `uses Net` |
| [misuse-port-as-a-number](misuse-port-as-a-number.kav) | misuse | negative | `8080` where an address goes |
| [misuse-error-not-handled](misuse-error-not-handled.kav) | misuse | negative | The `StartError` neither passed on nor caught |
| n/a | fails | | every failure of `run` is a `StartError` from `ready` or the listener; they are the cases above |
| n/a | attack | | requests reach `handle`; attacks are in [app-handle](../app-handle/README.md) |
| n/a | stages | | no `require`; `ready`'s checks run when the program runs |
