# router.Router

`router.Router`: routes by method and path pattern, a tree of path segments built once and then only read, so every core reads it at once with no lock. Its fields are private: another package makes one with [`router.new`](../new/README.md), adds routes with [`route`](../router-route/README.md) and asks with [`find`](../router-find/README.md). Documented in the [router README](../../../../packages/router/README.md) and [src/lib.kav](../../../../packages/router/src/lib.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-build-and-find](basic-build-and-find.kav) | basic | positive | made, given routes, asked |
| [forms-in-a-loop](forms-in-a-loop.kav) | forms | positive | built in a loop over a list of routes |
| [forms-from-a-function](forms-from-a-function.kav) | forms | positive | built in a function that passes errors on |
| n/a | layout | | Made by the tool from the other cases |
| n/a | inputs | | Its fields are private; inputs are its methods' |
| n/a | types | | No generics |
| n/a | nest | | Shown in [new/nest-as-a-field-default](../new/nest-as-a-field-default.kav) |
| n/a | chain | | Shown in [router-route/chain-route-then-find](../router-route/chain-route-then-find.kav) |
| n/a | places | | Pure: no capability |
| n/a | mix | | Shown in [cors/preflight/inputs-methods-from-the-router](../../cors/preflight/inputs-methods-from-the-router.kav) |
| [edges-old-value-unchanged](edges-old-value-unchanged.kav) | edges | positive | route gives a new router; the old one is unchanged |
| [edges-many-routes](edges-many-routes.kav) | edges | positive | five hundred routes |
| [misuse-make-by-fields](misuse-make-by-fields.kav) | misuse | negative | made by its private fields |
| [misuse-read-nodes](misuse-read-nodes.kav) | misuse | negative | its private tree read |
| n/a | fails | | Its methods fail, not the type: see [router-route](../router-route/README.md) |
| n/a | recipes | | Shown in [router-find/recipes-dispatch-to-handlers](../router-find/recipes-dispatch-to-handlers.kav) |
| n/a | stages | | Nothing in it is checked while compiling |
