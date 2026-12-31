# cors.allows

`cors.allows(policy: Policy, origin: String) -> Bool`: whether `origin`, as a browser sent it, may call the API. An origin is `scheme://host[:port]`, compared without regard to case; `https://*.example.com` matches subdomains, not `example.com`, not `evilexample.com`, not another scheme or port; `*` matches any origin; `null` never. Documented in the [cors README](../../../../packages/cors/README.md#matching-rules), [guide 5](../../../../docs/guide/05-security.md#cors) and [decision 0003](../../../../docs/decisions/0003-secure-by-default.md). Its `example` clauses are not copied here.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-exact-origin](basic-exact-origin.kav) | basic | positive | an exact match may call; another site may not |
| n/a | forms | | One way to write it: a function call |
| n/a | layout | | Made by the tool from the other cases |
| [inputs-origin-header](inputs-origin-header.kav) | inputs | positive | the origin from a request's header |
| n/a | types | | Takes `Policy` and `String`, gives `Bool` |
| [nest-in-a-filter](nest-in-a-filter.kav) | nest | positive | inside filter's lambda |
| n/a | chain | | Gives a `Bool`; nest covers it |
| n/a | places | | Pure: no capability |
| n/a | mix | | Shown with `std.http` in recipes |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 10 rows | case, ports (a default port written out too), lists, `*`, deep subdomains, no origins |
| [misuse-arguments-swapped](misuse-arguments-swapped.kav) | misuse | negative | origin and policy swapped |
| n/a | fails | | It can't fail |
| [attack-exact.matrix.toml](attack-exact.matrix.toml) | attack | positive, matrix (full) | 11 origins × 2 lists × credentials: only the exact origin passes |
| [attack-pattern.matrix.toml](attack-pattern.matrix.toml) | attack | positive, matrix (full) | 10 origins × credentials against `https://*.shop.example` |
| [recipes-gate-a-browser-call](recipes-gate-a-browser-call.kav) | recipes | positive | 403 for a site the policy doesn't name |
| n/a | stages | | No compile-time check |
