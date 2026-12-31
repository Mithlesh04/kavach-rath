# router

Usage cases for Rath's `router` package: which route answers a request's method and path, with `:name` and `*name` pieces ([package README](../../../packages/router/README.md), [decision 0004](../../../docs/decisions/0004-route-patterns-with-colon.md)). Pure: no capabilities. It enforces a security rule ([decision 0003](../../../docs/decisions/0003-secure-by-default.md), point 3): ambiguous paths are refused, never cleaned up, so `find` and `segments` have `attack` cases. Items of the modules `path` and `pattern` are named with their module (`router.segments`) and reached with `use router.{…}`. Cases count hand-written files plus table rows; a matrix counts once.

| Item | Kind | Cases | About |
|---|---|---|---|
| [new](new/README.md) | function | 5 | a router with no routes |
| [router](router/README.md) | type | 7 | `Router`: routes by method and pattern, built once and only read |
| [router-route](router-route/README.md) | method | 38 | `Router.route`: add a route; every refused pattern and method |
| [router-find](router-find/README.md) | method | 32 | `Router.find`: precedence, fallback, HEAD, 405, 404; 18 path tricks in a matrix |
| [found](found/README.md) | type | 6 | `Found`: what a request leads to |
| [route-error](route-error/README.md) | type | 4 | `RouteError`: why a route can't be added |
| [segments](segments/README.md) | function | 38 | `router.segments`: a path cut and decoded, tricks refused |
| [path-error](path-error/README.md) | type | 5 | `router.PathError`: why a path is refused |
| [piece](piece/README.md) | type | 5 | `router.Piece`: one piece of a pattern |
| [pattern-error](pattern-error/README.md) | type | 4 | `router.PatternError`: why a pattern is refused |

## Open questions

Answered 2027-01-01 in the [package README](../../../packages/router/README.md#details): the root offers `PathError`, `segments`, `PatternError`, `Piece` and `parse` ([found/forms-names-from-the-root](found/forms-names-from-the-root.kav)), and `parse` is `pub(out)`, so a `Piece` can be had; a lowercase method gives `NotAllowed`, a double-encoded path is decoded once and passed on as text ([router-find/edges](router-find/edges.cases.toml)), the order of `params` is not promised, and control characters are refused (`ControlChar`). None are left.
