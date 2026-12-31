# router.Router.find

`r.find(method: String, path: String) -> Found`: the route for `method` and the request path. Fixed text wins over `:name`, which wins over `*name`; a failed fixed branch falls back to the named piece; `HEAD` takes the `GET` route when there is no `HEAD` one. The path is split, then each segment decoded: `.`, `..` (also `%2e%2e`), `%2F`, `\`, `%5C`, empty segments, bad escapes and a byte 0 give `BadPath`, refused, never normalised. Documented in the [router README](../../../../packages/router/README.md), [design/security-model.md](../../../../docs/design/security-model.md#input) and [decision 0003](../../../../docs/decisions/0003-secure-by-default.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-named-piece](basic-named-piece.kav) | basic | positive | a route with its named piece |
| n/a | forms | | One way to write it: a method call |
| n/a | layout | | Made by the tool from the other cases |
| [inputs-requests-in-a-loop](inputs-requests-in-a-loop.kav) | inputs | positive | method and path from variables |
| n/a | types | | No generics |
| [nest-status-of-a-request](nest-status-of-a-request.kav) | nest | positive | the result passed straight to a status function |
| [chain-then-read-a-param](chain-then-read-a-param.kav) | chain | positive | a named piece read and used as a number |
| n/a | places | | Pure: no capability |
| n/a | mix | | Shown with cors in [cors/preflight/inputs-methods-from-the-router](../../cors/preflight/inputs-methods-from-the-router.kav) |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 23 rows | precedence, fallback, decoding once, rest pieces, HEAD, lowercase methods, 405, 404 |
| [misuse-try-on-find](misuse-try-on-find.kav) | misuse | warning | try on a call that can't fail: a warning |
| [misuse-found-as-a-number](misuse-found-as-a-number.kav) | misuse | negative | the result used as the route's number |
| n/a | fails | | It can't fail: refusals are `Found` values |
| [attack.matrix.toml](attack.matrix.toml) | attack | positive, matrix (pairwise) | 18 path tricks × 3 route shapes × 4 methods: each `BadPath` |
| [attack-dot-dot-never-reaches-rest](attack-dot-dot-never-reaches-rest.kav) | attack | positive | a rest route serves its folder and refuses climbing out |
| [recipes-dispatch-to-handlers](recipes-dispatch-to-handlers.kav) | recipes | positive | a small dispatcher with every answer's status |
| n/a | stages | | No compile-time check: a literal path runs as one from a request |
