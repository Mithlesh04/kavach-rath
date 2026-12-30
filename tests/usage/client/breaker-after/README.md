# client.breaker.after

`breaker.after(s: State, ok: Bool, now_ms: Int, threshold: Int) -> State`: the state after a call: a success closes the breaker; a failure counts, opens it at `threshold` in a row, and reopens it after a failed trial. `require threshold >= 1 and threshold <= 1_000`, `require s.failures >= 0 and s.failures <= 1_000_000`. Pure: `Breaker.record` uses it. Documented in [the client README](../../../../packages/client/README.md) and [packages/client/src/breaker.kav](../../../../packages/client/src/breaker.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-failure-counts](basic-a-failure-counts.kav) | basic | positive | a failure counted; the fifth opens it |
| n/a | forms | | one function form |
| n/a | layout | | made by the tool from other cases |
| [inputs-states-and-results.cases.toml](inputs-states-and-results.cases.toml) | inputs | positive, 6 rows | success, failures, trials, threshold 1 |
| n/a | types | | takes and gives `State` |
| n/a | nest | | covered by chain |
| [chain-a-bad-minute](chain-a-bad-minute.kav) | chain | positive | three calls folded |
| n/a | places | | pure, no capability |
| [edges-thresholds.cases.toml](edges-thresholds.cases.toml) | edges | failure, 3 rows | thresholds 0, 1,001, -5 worked out: a panic |
| [misuse-ok-as-a-status](misuse-ok-as-a-status.kav) | misuse | negative | a status for `ok` |
| n/a | fails | | never fails |
| n/a | attack | | nothing to attack; the breaker's protection is `call`'s mix case |
| n/a | recipes | | `Breaker.record` uses it |
| [stages-threshold-zero-known-while-compiling](stages-threshold-zero-known-while-compiling.kav) | stages | negative | `0` written: `always-fails` |
