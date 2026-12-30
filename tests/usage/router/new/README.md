# router.new

`router.new() -> Router`: a router with no routes. Routes are then added with [`Router.route`](../router-route/README.md). Documented in the [router README](../../../../packages/router/README.md) and [src/lib.kav](../../../../packages/router/src/lib.kav). Its `example` clause (`new().find("GET", "/")`) is not copied here.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-empty-router](basic-empty-router.kav) | basic | positive | a new router finds nothing |
| n/a | forms | | One way to write it: a call with no arguments |
| n/a | layout | | Made by the tool from the other cases |
| n/a | inputs | | It takes nothing |
| n/a | types | | Gives `Router`, no generics |
| [nest-as-a-field-default](nest-as-a-field-default.kav) | nest | positive | the default of a record's field |
| [chain-then-route](chain-then-route.kav) | chain | positive | a route added straight onto it |
| n/a | places | | Pure: no capability |
| n/a | mix | | Shown in [router-find/recipes-dispatch-to-handlers](../router-find/recipes-dispatch-to-handlers.kav) |
| [edges-unsafe-path-with-no-routes](edges-unsafe-path-with-no-routes.kav) | edges | positive | an unsafe path is BadPath even with no routes |
| [misuse-arguments](misuse-arguments.kav) | misuse | negative | an argument passed to new |
| n/a | fails | | It can't fail |
| n/a | recipes | | Shown in [router-find/recipes-dispatch-to-handlers](../router-find/recipes-dispatch-to-handlers.kav) |
| n/a | stages | | Nothing in it is checked while compiling |
