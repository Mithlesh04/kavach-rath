# ratelimit.name_ok

`name_ok(name: String) -> Bool`: whether `name` can name a policy in the `RateLimit` headers: 1 to 64 letters, digits, `-`, `_` or `.` ([package README](../../../../packages/ratelimit/README.md#the-details)). `policy_header` and `state_header` `require` it.

| Case | Category | Check | About |
|---|---|---|---|
| [edges.cases.toml](edges.cases.toml) | edges | positive, 10 rows | names that fit; empty, too long, a space, a quote, a semicolon, a backslash, non-Latin letters |
| [../policy-header/misuse-a-name-with-a-quote.kav](../policy-header/misuse-a-name-with-a-quote.kav) | misuse | negative | a written name with a quote is refused while compiling |
| n/a | fails | | it can't fail |
| n/a | places | | no capability |
