# client.budget.retry

`budget.retry(milli: Int) -> (Int, Bool)`: whether a retry may go out with `milli` thousandths of a token left, and the tokens after: a retry costs one token (1,000) and goes out only while more than half the 10 tokens are left. `require milli >= 0 and milli <= max_milli` (10,000). Pure: `Budget.take_retry` uses it. Documented in [the client README](../../../../packages/client/README.md) and [packages/client/src/budget.kav](../../../../packages/client/src/budget.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-the-contract-examples](basic-the-contract-examples.kav) | basic | positive | full and half |
| n/a | forms | | one function form |
| n/a | layout | | made by the tool from other cases |
| [inputs-tokens-left.cases.toml](inputs-tokens-left.cases.toml) | inputs | positive, 5 rows | full, just over half, half, empty |
| n/a | types | | takes `Int`, gives `(Int, Bool)` |
| n/a | nest | | covered by chain |
| [chain-five-retries](chain-five-retries.kav) | chain | positive | each result into the next call |
| n/a | places | | pure, no capability |
| [edges-limits-past.cases.toml](edges-limits-past.cases.toml) | edges | failure, 2 rows | one past the top and the bottom; the limits themselves are inputs rows |
| [misuse-tokens-not-in-thousandths](misuse-tokens-not-in-thousandths.kav) | misuse | negative | a `Float` |
| n/a | fails | | never fails |
| n/a | attack | | nothing to attack |
| n/a | recipes | | `Budget.take_retry` uses it |
| [stages-past-the-top-known-while-compiling](stages-past-the-top-known-while-compiling.kav) | stages | negative | `20_000` written: `always-fails` |
| [stages-below-zero-worked-out-while-running](stages-below-zero-worked-out-while-running.kav) | stages | failure | `-1_000` worked out: a panic |
