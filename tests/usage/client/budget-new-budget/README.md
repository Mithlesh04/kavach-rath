# client.budget.new_budget

`budget.new_budget() -> Budget`: a full retry budget for one service. Keep one per service in the app's state and pass it to `call` as `budget:`. Documented in [the client README](../../../../packages/client/README.md) and [packages/client/src/budget.kav](../../../../packages/client/src/budget.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-full-budget](basic-a-full-budget.kav) | basic | positive | five retries |
| n/a | forms | | one function form |
| n/a | layout | | made by the tool from other cases |
| [inputs-one-per-service](inputs-one-per-service.kav) | inputs | positive | two budgets, apart |
| n/a | types | | gives `Budget` |
| [nest-in-a-record](nest-in-a-record.kav) | nest | positive | inside a record literal |
| n/a | chain | | covered by nest |
| n/a | places | | pure, no capability |
| n/a | edges | | takes nothing; a full budget is basic |
| [misuse-a-size](misuse-a-size.kav) | misuse | negative | an argument it doesn't take |
| n/a | fails | | never fails |
| n/a | attack | | nothing to attack |
| n/a | recipes | | `call` with `budget:` |
| n/a | stages | | no `require` |
