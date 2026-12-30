# client.breaker.Breaker.record

`Breaker.record(self, ok: Bool, now_ms: Int)`: counts a call's result: a success closes the breaker; a failure counts, opens it at its `failures` in a row, and reopens it after a failed trial (`breaker.after`). `call` records server failures (no answer, 5xx) as failures and everything else as success. Documented in [the client README](../../../../packages/client/README.md) and [packages/client/src/breaker.kav](../../../../packages/client/src/breaker.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-failures-in-a-row](basic-failures-in-a-row.kav) | basic | positive | three failures open it |
| n/a | forms | | one method form |
| n/a | layout | | made by the tool from other cases |
| [inputs-results-in-a-list.cases.toml](inputs-results-in-a-list.cases.toml) | inputs | positive, 5 rows | results from a list, with successes between |
| n/a | types | | takes `Bool` and `Int`, gives nothing |
| n/a | nest, chain | | gives no value |
| [places-shared-by-tasks](places-shared-by-tasks.kav) | places | positive | three tasks, one breaker |
| [edges-a-success-during-the-trial](edges-a-success-during-the-trial.kav) | edges | positive | the trial closes it |
| [misuse-a-status-for-ok](misuse-a-status-for-ok.kav) | misuse | negative | a status for `ok` |
| n/a | fails | | never fails |
| n/a | attack | | nothing to attack |
| n/a | recipes | | `call/mix-a-breaker-through-an-outage` |
| n/a | stages | | no `require` |
