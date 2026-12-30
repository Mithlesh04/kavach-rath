# router

Usage cases for Rath's `router` package: which route answers a request's method and path, with `:name` and `*name` pieces ([package README](../../../packages/router/README.md), [decision 0004](../../../docs/decisions/0004-route-patterns-with-colon.md)). Pure: no capabilities. It enforces a security rule ([decision 0003](../../../docs/decisions/0003-secure-by-default.md), point 3): ambiguous paths are refused, never cleaned up, so `find` and `segments` have `attack` cases. Items of the modules `path` and `pattern` are named with their module (`router.path.segments`) and reached with `use router.path.{…}`. Cases count hand-written files plus table rows; a matrix counts once.

| Item | Kind | Cases | About |
|---|---|---|---|
| [new](new/README.md) | function | 5 | a router with no routes |
| [router](router/README.md) | type | 7 | `Router`: routes by method and pattern, built once and only read |
| [router-route](router-route/README.md) | method | 38 | `Router.route`: add a route; every refused pattern and method |
| [router-find](router-find/README.md) | method | 30 | `Router.find`: precedence, fallback, HEAD, 405, 404; 18 path tricks in a matrix |
| [found](found/README.md) | type | 5 | `Found`: what a request leads to |
| [route-error](route-error/README.md) | type | 4 | `RouteError`: why a route can't be added |
| [segments](path-segments/README.md) | function | 38 | `router.path.segments`: a path cut and decoded, tricks refused |
| [path-error](path-path-error/README.md) | type | 5 | `router.path.PathError`: why a path is refused |
| [piece](pattern-piece/README.md) | type | 5 | `router.pattern.Piece`: one piece of a pattern |
| [pattern-error](pattern-pattern-error/README.md) | type | 4 | `router.pattern.PatternError`: why a pattern is refused |

## Open questions

Cases left out until the package's README, the guide or a decision answers these:

1. `src/lib.kav` doesn't re-export the `pub(out)` names of its modules (`pub(out) use path.{PathError, segments}`). The cases reach them as `router.path.PathError` and `router.pattern.PatternError`; a program matching `Found.BadPath(error)` needs that long name. Should the root offer them?
2. `Piece` is `pub(out)`, but nothing offered to other packages gives or takes one: `parse` is only `pub`. Should `parse` be `pub(out)`, or `Piece` only `pub`?
3. A double-encoded path (`/files/%252e%252e/secret`, `double-encoded` in [values.toml](../values.toml)) is decoded once to the segment `%2e%2e`, which is no dot segment, so `/files/*path` would match it with `{"path": "%2e%2e/secret"}`. The rules list `..` and `%2e%2e` only. Is a segment still holding `%` after decoding refused, or passed on for the handler (or the `files` package) to refuse? Left out of the attack cases.
4. The order of keys in `Matched`'s `params` for a pattern with several named pieces is not documented; the cases read params by name instead of printing the dict.
5. `find` with a lowercase method (`get`) on a path with a `GET` route: `NotAllowed` or `NotFound`?
6. A segment holding the decoded text `/` through an overlong escape is refused as `NotText`; is a decoded segment with other control characters (`%0A`, a line break) meant to pass?
