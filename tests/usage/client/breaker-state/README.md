# client.breaker.State

`breaker.State { failures: Int, opened_at: Int, trial: Bool }`: where a circuit breaker stands: failures in a row, when it opened (`-1`: closed), and whether a trial call is out. `breaker.after` gives the next one. Documented in [packages/client/src/breaker.kav](../../../../packages/client/src/breaker.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-closed-state](basic-a-closed-state.kav) | basic | positive | a closed breaker's state |
| [forms-literal-and-after](forms-literal-and-after.kav) | forms | positive | a literal, `after`, `with` |
| n/a | layout | | made by the tool from other cases |
| [edges-opened-at-zero](edges-opened-at-zero.kav) | edges | positive | opened at time 0 |
| [misuse-trial-left-out](misuse-trial-left-out.kav) | misuse | negative | a field left out |
