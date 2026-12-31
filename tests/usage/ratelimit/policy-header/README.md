# ratelimit.policy_header

`policy_header(name: String, limit: Limit) -> String`: the `RateLimit-Policy` header value for a limit named `name` (IETF httpapi rate-limit header fields): the quota and the window in seconds. Its `example` gives `"api";q=100;w=60` ([src/lib.kav](../../../../packages/ratelimit/src/lib.kav), [guide 5](../../../../docs/guide/05-security.md#rate-limits)).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-hundred-a-minute](basic-a-hundred-a-minute.kav) | basic | positive | the contract's example |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 4 rows | the name as a literal, a variable, an expression, a call |
| [nest-in-a-header](nest-in-a-header.kav) | nest | positive | inside a `Header` |
| [chain-read-the-quota](chain-read-the-quota.kav) | chain | positive | split to read the quota |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 4 rows | the smallest and largest limits; half a second is `w=1`; the burst isn't shown |
| [misuse-arguments-swapped](misuse-arguments-swapped.kav) | misuse | negative | limit and name swapped |
| [misuse-a-name-with-a-quote](misuse-a-name-with-a-quote.kav) | misuse | negative | a quote in a written name is refused while compiling |
| [misuse-missing-name](misuse-missing-name.kav) | misuse | negative | the name is needed |
| n/a | fails | | pure, with no error type |
| n/a | attack | | the app chooses the name; a name with a quote or a window under a second are open questions (group README) |
