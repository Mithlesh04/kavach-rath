# router.Found

`router.Found = Matched(route: Int, params: {String: String}) | NotAllowed(allowed: [String]) | NotFound | BadPath(error: PathError)`: what a request's method and path lead to: a route with the path's named pieces, a path whose routes take other methods (405, with those methods), no route (404), or a path refused as unsafe (400). Documented in the [router README](../../../../packages/router/README.md) and [src/lib.kav](../../../../packages/router/src/lib.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-match-every-variant](basic-match-every-variant.kav) | basic | positive | a match handles all four |
| [forms-each-variant](forms-each-variant.kav) | forms | positive | each variant written by hand |
| [forms-names-from-the-root](forms-names-from-the-root.kav) | forms | positive | `PathError`, `segments`, `Piece` and `parse` from the root |
| n/a | layout | | Made by the tool from the other cases |
| n/a | inputs | | A union: its variants are shown in forms |
| n/a | types | | No generics |
| n/a | nest | | Shown in [router-find/nest-status-of-a-request](../router-find/nest-status-of-a-request.kav) |
| n/a | chain | | Shown in [router-find/chain-then-read-a-param](../router-find/chain-then-read-a-param.kav) |
| n/a | places | | Pure: no capability |
| n/a | mix | | Shown in [cors/preflight/inputs-methods-from-the-router](../../cors/preflight/inputs-methods-from-the-router.kav) |
| [edges-compare](edges-compare.kav) | edges | positive | equality with a hand-written value, and `is` |
| [misuse-not-covered](misuse-not-covered.kav) | misuse | negative | a match without BadPath |
| [misuse-wrong-field-name](misuse-wrong-field-name.kav) | misuse | negative | a field Matched doesn't have |
| n/a | fails | | Making one can't fail |
| n/a | attack | | The refusals are made by [router-find](../router-find/README.md) |
| n/a | recipes | | Shown in [router-find/recipes-dispatch-to-handlers](../router-find/recipes-dispatch-to-handlers.kav) |
| n/a | stages | | Nothing in it is checked while compiling |
