# router.Router.route

`r.route(method: String, pattern: String, id: Int) -> Router ! RouteError`: this router with `method` and `pattern` leading to `id`, a number the caller chooses (an index into its own list). Patterns are `/orders`, `/orders/:id` and `/files/*path` ([decision 0004](../../../../docs/decisions/0004-route-patterns-with-colon.md)). Refused: a pattern without a leading `/`, an empty piece, a name that isn't lowercase letters, digits and `_`, a name used twice, `*name` not last, a method and pattern already taken, a named piece called differently from one at the same place, and a method that isn't a word of capital letters. Documented in the [router README](../../../../packages/router/README.md) and [src/lib.kav](../../../../packages/router/src/lib.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-one-route](basic-one-route.kav) | basic | positive | one route, found |
| n/a | forms | | One way to write it: a method call; ways to hold the router are in [router](../router/README.md) |
| n/a | layout | | Made by the tool from the other cases |
| [inputs-from-a-handler-list](inputs-from-a-handler-list.kav) | inputs | positive | ids are indexes into the caller's list |
| n/a | types | | No generics |
| n/a | nest | | Shown in [router/forms-from-a-function](../router/forms-from-a-function.kav) |
| [chain-route-then-find](chain-route-then-find.kav) | chain | positive | find called on route's result |
| n/a | places | | Pure: no capability |
| n/a | mix | | Shown in [router-find/recipes-dispatch-to-handlers](../router-find/recipes-dispatch-to-handlers.kav) |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 8 rows | root, deep, rest at root, names with `_` and digits, other methods, Unicode |
| [edges-named-and-rest](edges-named-and-rest.kav) | edges | positive | a named piece and a rest piece in one pattern |
| [edges-same-pattern-other-methods](edges-same-pattern-other-methods.kav) | edges | positive | one pattern for two methods |
| [misuse-bad-pattern.cases.toml](misuse-bad-pattern.cases.toml) | misuse | failure, 14 rows | every pattern refused when added, with its fix |
| [misuse-bad-method.cases.toml](misuse-bad-method.cases.toml) | misuse | failure, 7 rows | methods that aren't a word of capital letters |
| [misuse-taken](misuse-taken.kav) | misuse | failure | a method and pattern added twice |
| [misuse-name-clash](misuse-name-clash.kav) | misuse | failure | two names at one place |
| [misuse-missing-try](misuse-missing-try.kav) | misuse | negative | a result that can fail used without try |
| [misuse-id-as-text](misuse-id-as-text.kav) | misuse | negative | a name where the id number goes |
| n/a | fails | | Every failure is a mistake in the routes: listed as misuse |
| n/a | attack | | Patterns come from the program, not from requests: see [router-find](../router-find/README.md) |
| n/a | recipes | | Shown in [router-find/recipes-dispatch-to-handlers](../router-find/recipes-dispatch-to-handlers.kav) |
| n/a | stages | | No compile-time check of patterns: a literal pattern is checked when the program runs |
