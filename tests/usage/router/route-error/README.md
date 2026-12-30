# router.RouteError

`router.RouteError = BadPattern(error: PatternError) | Taken(method: String, pattern: String) | NameClash(pattern: String, name: String, other: String) | BadMethod(method: String)`: why a route can't be added. Documented in the [router README](../../../../packages/router/README.md#refused-when-added) and [src/lib.kav](../../../../packages/router/src/lib.kav). The routes that cause each one are in [router-route](../router-route/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-say-why](basic-say-why.kav) | basic | positive | a match says why a route was refused |
| [forms-each-variant](forms-each-variant.kav) | forms | positive | each variant written by hand |
| n/a | layout | | Made by the tool from the other cases |
| n/a | inputs | | A union: its variants are shown in forms |
| n/a | types | | No generics |
| [edges-inner-pattern-error](edges-inner-pattern-error.kav) | edges | positive | the PatternError inside matched in one pattern |
| n/a | nest | | Shown in edges-inner-pattern-error: a pattern nested in a pattern |
| n/a | chain | | A union has no methods of its own |
| n/a | places | | Pure: no capability |
| n/a | mix | | Shown in [router/forms-from-a-function](../router/forms-from-a-function.kav) |
| [misuse-not-covered](misuse-not-covered.kav) | misuse | negative | a match without BadMethod |
| n/a | fails | | Making one can't fail |
| n/a | recipes | | Shown in [router-route/misuse-bad-pattern.cases.toml](../router-route/misuse-bad-pattern.cases.toml) |
| n/a | stages | | Nothing in it is checked while compiling |
