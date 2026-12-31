# cors.headers

`cors.headers(policy: Policy, origin: String?) -> [Header]`: the headers for an ordinary answer to `origin`: always `vary: origin`, so a cache never gives one site's answer to another; then, when the origin is allowed, `access-control-allow-origin` (`*` only for `*` without credentials), `access-control-allow-credentials: true` with credentials, and `access-control-expose-headers` when `expose` is set. Documented in the [cors README](../../../../packages/cors/README.md) and [src/lib.kav](../../../../packages/cors/src/lib.kav). Its `example` clauses are not copied here.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-allowed-origin](basic-allowed-origin.kav) | basic | positive | vary, then the allowed origin |
| n/a | forms | | One way to write it: a function call |
| n/a | layout | | Made by the tool from the other cases |
| [inputs-optional-origin](inputs-optional-origin.kav) | inputs | positive | the request's optional Origin header passed as it is |
| n/a | types | | Takes `String?`, gives `[std.http.Header]` |
| n/a | nest | | Shown in inputs-optional-origin: inside `len()` |
| [chain-names-only](chain-names-only.kav) | chain | positive | the names taken with map |
| n/a | places | | Pure: no capability |
| n/a | mix | | Shown with `std.http` in inputs-optional-origin |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 8 rows | `*`, credentials, both at once, expose, patterns, a refused origin, the origin as sent, the order |
| [misuse-origin-as-a-list](misuse-origin-as-a-list.kav) | misuse | negative | a list where one origin goes |
| n/a | fails | | It can't fail |
| [attack.cases.toml](attack.cases.toml) | attack | positive, 5 rows | the shared hostile origins of [values.toml](../../values.toml): never echoed |
| n/a | recipes | | Shown in [allows/recipes-gate-a-browser-call](../allows/recipes-gate-a-browser-call.kav) |
| n/a | stages | | No compile-time check |
