# cors.check

`cors.check(policy: Policy) -> Policy ! PolicyError`: the policy, or why it is unsafe: `*` with credentials, `null`, an origin with a path or without `https://` or `http://`, a bad subdomain pattern, a negative `max_age`. Rath calls it when the program starts, so an unsafe policy stops the app instead of reaching a security review. Documented in the [cors README](../../../../packages/cors/README.md), [src/lib.kav](../../../../packages/cors/src/lib.kav), [guide 5](../../../../docs/guide/05-security.md#cors) and [decision 0003](../../../../docs/decisions/0003-secure-by-default.md). Its `example` clauses are not copied here.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-good-policy](basic-good-policy.kav) | basic | positive | a safe policy comes back as it is |
| n/a | forms | | One way to write it: a function call |
| n/a | layout | | Made by the tool from the other cases |
| [inputs-from-a-setting](inputs-from-a-setting.kav) | inputs | positive | origins from a setting, good and bad |
| n/a | types | | Takes and gives `Policy` |
| [nest-allows-after-check](nest-allows-after-check.kav) | nest | positive | the checked policy straight into allows |
| n/a | chain | | Shown in nest-allows-after-check |
| n/a | places | | Pure: no capability |
| n/a | mix | | Shown in inputs-from-a-setting |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 11 rows | no origins, ports, local http, patterns, `*` alone, max_age at and inside its limit |
| [misuse-unsafe.cases.toml](misuse-unsafe.cases.toml) | misuse | failure, 8 rows | `*` with credentials, `null`, paths, schemes, max_age past its limit |
| [misuse-bad-pattern.cases.toml](misuse-bad-pattern.cases.toml) | misuse | failure, 6 rows | subdomain patterns that aren't `*.` and a domain |
| [misuse-missing-try](misuse-missing-try.kav) | misuse | negative | a result that can fail used without try |
| n/a | fails | | Every refusal is a mistake in the policy: listed as misuse |
| n/a | attack | | Its input is the program's own policy, not a request; attacks are in [allows](../allows/README.md), [headers](../headers/README.md), [preflight](../preflight/README.md) |
| n/a | recipes | | Shown in inputs-from-a-setting |
| n/a | stages | | No compile-time check: a literal policy is checked when the program runs |
