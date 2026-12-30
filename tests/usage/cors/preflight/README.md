# cors.preflight

`cors.preflight(policy: Policy, origin: String, method: String, wanted: [String], methods: [String]) -> [Header]?`: the answer to a preflight (`OPTIONS` with `access-control-request-method`): its headers when `origin` may send `method` with the `wanted` headers to a path whose routes take `methods`, or `none` to refuse it. Preflights are answered from the routes, so the allowed methods are always exact. Documented in the [cors README](../../../../packages/cors/README.md), [src/lib.kav](../../../../packages/cors/src/lib.kav) and [guide 5](../../../../docs/guide/05-security.md#cors). Its `example` clauses are not copied here.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-post-with-json](basic-post-with-json.kav) | basic | positive | a JSON POST from an allowed site |
| n/a | forms | | One way to write it: a function call |
| n/a | layout | | Made by the tool from the other cases |
| [inputs-methods-from-the-router](inputs-methods-from-the-router.kav) | inputs | positive | the methods from the router's 405 |
| n/a | types | | Gives `[std.http.Header]?` |
| [nest-refused-is-none](nest-refused-is-none.kav) | nest | positive | a refusal is none |
| [chain-allow-methods](chain-allow-methods.kav) | chain | positive | the methods picked out with filter and map |
| n/a | places | | Pure: no capability |
| n/a | mix | | Shown with router in inputs-methods-from-the-router |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 7 rows | headers asked in capitals or with spaces, custom headers, max_age 0 |
| [misuse-methods-as-text](misuse-methods-as-text.kav) | misuse | negative | the methods as one text |
| n/a | fails | | It can't fail: a refusal is `none` |
| [attack.matrix.toml](attack.matrix.toml) | attack | positive, matrix (3-wise) | 7 origins × 5 methods × credentials × 3 header sets: only the named site |
| [attack-refused.cases.toml](attack-refused.cases.toml) | attack | positive, 6 rows | methods not routed, headers not listed |
| n/a | recipes | | Shown in inputs-methods-from-the-router |
| n/a | stages | | No compile-time check |
