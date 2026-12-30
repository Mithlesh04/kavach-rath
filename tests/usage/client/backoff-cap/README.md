# client.backoff_cap

`client.backoff_cap(retry: Retry, n: Int) -> Int`: the most to wait before attempt `n` (from 1): `base_ms` doubled `n - 1` times, at most `max_ms`. A call waits a random time up to it (full jitter). `require n >= 1`. Documented in [the client README](../../../../packages/client/README.md) and [packages/client/src/lib.kav](../../../../packages/client/src/lib.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-the-contract-examples](basic-the-contract-examples.kav) | basic | positive | the contract's three examples |
| n/a | forms | | one function form |
| n/a | layout | | made by the tool from other cases |
| [inputs-attempts.cases.toml](inputs-attempts.cases.toml) | inputs | positive, 9 rows | doubling, the cap reached, a base equal to the cap, attempt 1,000 |
| n/a | types | | takes `Retry` and `Int`, gives `Int` |
| n/a | nest | | covered by chain |
| [chain-each-wait](chain-each-wait.kav) | chain | positive | inside `map` |
| n/a | places | | pure, no capability |
| n/a | edges | | the first attempt and the cap are inputs rows |
| [misuse-arguments-swapped](misuse-arguments-swapped.kav) | misuse | negative | the arguments swapped |
| n/a | fails | | never fails |
| n/a | attack | | nothing to attack |
| n/a | recipes | | `call` uses it |
| [stages-attempt-zero-known-while-compiling](stages-attempt-zero-known-while-compiling.kav) | stages | negative | `0` written: `always-fails` |
| [stages-attempt-zero-worked-out-while-running](stages-attempt-zero-worked-out-while-running.kav) | stages | failure | the same, worked out: a panic |
