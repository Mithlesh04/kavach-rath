# ratelimit.state_header

`state_header(name: String, taken: Taken) -> String`: the `RateLimit` header value after a take (IETF httpapi rate-limit header fields): what is left and the seconds until the next token. Its `example` gives `"api";r=0;t=2` for a wait of 1,500 ms ([src/lib.kav](../../../../packages/ratelimit/src/lib.kav)).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-two-seconds-to-wait](basic-two-seconds-to-wait.kav) | basic | positive | the contract's example |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 3 rows | `take`'s result in place, a variable, a literal |
| [chain-refused-then-header](chain-refused-then-header.kav) | chain | positive | a refused take feeds it |
| n/a | nest | | it is nested in a `Header` in [recipes-both-headers-on-an-answer](recipes-both-headers-on-an-answer.kav) |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 5 rows | no wait, one second, a minute, the longest wait, many left |
| [edges-one-ms-is-one-second](edges-one-ms-is-one-second.kav) | edges | positive | 1 ms to wait is `t=1` |
| [misuse-a-limit-for-the-taken](misuse-a-limit-for-the-taken.kav) | misuse | negative | a `Limit` where a `Taken` goes |
| n/a | fails | | pure, with no error type |
| [recipes-both-headers-on-an-answer](recipes-both-headers-on-an-answer.kav) | recipes | positive | policy and state on one answer |
| n/a | attack | | the values come from `take`; waits that aren't whole seconds other than the example are an open question (group README) |
