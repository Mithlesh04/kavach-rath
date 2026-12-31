# rath.App.serve

`app.serve(route, handler, access: Access.SignedIn, status: 200, roles: [], callers: []) -> App<S>` answers a contract's route value, `Route<P, R, E>` from package `contract`, with a handler of exactly those types: `fn(P, Ctx<S>) -> R ! E`. The method and pattern come from the route, so the service and its callers can't disagree. With `callers`, only the services named may call it (`ctx.user.via`, from internal tokens). Documented in [guide 7](../../../../docs/guide/07-services.md), the [rath README](../../../../packages/rath/README.md) and the [contract README](../../../../packages/contract/README.md); the start-up checks in [design/architecture.md](../../../../docs/design/architecture.md#start-up-checks).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-answer-a-contract-route](basic-answer-a-contract-route.kav) | basic | positive | A `GET /orders/:id` contract route answered |
| n/a | forms | | `serve` is a method with one form |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 5 rows | The route from a call or a const; `status` left out, 201, 202 |
| n/a | nest | | `serve` gives an `App`; used by chaining |
| [chain-two-contract-routes](chain-two-contract-routes.kav) | chain | positive | Two routes of one contract, then a request to each |
| [mix-callers-allowed.cases.toml](mix-callers-allowed.cases.toml) | mix | positive, 4 rows | No callers, one, the second of two, a SPIFFE id |
| [edges-every-contract-method.cases.toml](edges-every-contract-method.cases.toml) | edges | positive, 5 rows | Each method a contract may name is the one answered; another is 405 |
| [misuse-handler-of-other-types](misuse-handler-of-other-types.kav) | misuse | negative | A handler whose result isn't the route's |
| [misuse-pattern-instead-of-route](misuse-pattern-instead-of-route.kav) | misuse | negative | A pattern where the route value goes |
| [fails-public-with-callers](fails-public-with-callers.kav) | fails | failure | `access: Access.Public` with `callers`: `StartError.PublicWithCallers` |
| [fails-same-route-twice](fails-same-route-twice.kav) | fails | failure | One route served twice: `StartError.BadRoute` with `Taken` |
| [attack-callers-refused.cases.toml](attack-callers-refused.cases.toml) | attack | failure, 4 rows | A service not listed, a user with the role but no service, a longer name, another namespace: 403 |
| [recipes-caller-and-service-share-a-contract](recipes-caller-and-service-share-a-contract.kav) | recipes | positive | The caller's request made by `contract.parts` from the served route |
| n/a | places | | `serve` needs no capability |
| n/a | stages | | no `require` on `serve`; `contract.route`'s own `require` belongs to the contract package |
