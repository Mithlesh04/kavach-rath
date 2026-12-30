# router.pattern.PatternError

`PatternError = NoLeadingSlash(pattern) | EmptyPiece(pattern) | BadName(pattern, name) | RestNotLast(pattern) | SameNameTwice(pattern, name)`, in the module `pattern` of the `router` package: why a route pattern can't be used. `RouteError.BadPattern` carries it. Documented in [src/pattern.kav](../../../../packages/router/src/pattern.kav), the [router README](../../../../packages/router/README.md#refused-when-added) and [decision 0004](../../../../docs/decisions/0004-route-patterns-with-colon.md). The patterns that cause each one are in [router-route/misuse-bad-pattern.cases.toml](../router-route/misuse-bad-pattern.cases.toml).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-from-a-route](basic-from-a-route.kav) | basic | positive | taken out of RouteError.BadPattern |
| [forms-each-variant](forms-each-variant.kav) | forms | positive | the five variants written by hand |
| n/a | layout | | Made by the tool from the other cases |
| n/a | inputs | | A union: its variants are shown in forms |
| n/a | types | | No generics |
| n/a | nest | | Shown in [route-error/edges-inner-pattern-error](../route-error/edges-inner-pattern-error.kav) |
| n/a | chain | | A union has no methods of its own |
| n/a | places | | Pure: no capability |
| n/a | mix | | Shown in [route-error](../route-error/README.md) |
| [edges-the-fix-to-suggest](edges-the-fix-to-suggest.kav) | edges | positive | each variant's fields say what to write instead |
| [misuse-not-covered](misuse-not-covered.kav) | misuse | negative | a match missing two variants |
| n/a | fails | | Making one can't fail |
| n/a | recipes | | Shown in edges-the-fix-to-suggest |
| n/a | stages | | Nothing in it is checked while compiling |
