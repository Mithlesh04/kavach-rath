# client.budget.Budget.take_retry

`Budget.take_retry(self) -> Bool`: takes a retry if the budget allows one (more than half its tokens left), and says whether it did. Atomic: shared by every task and core. Documented in [the client README](../../../../packages/client/README.md) and [packages/client/src/budget.kav](../../../../packages/client/src/budget.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-five-of-ten](basic-five-of-ten.kav) | basic | positive | ten asks |
| n/a | forms | | one method form |
| n/a | layout | | made by the tool from other cases |
| [inputs-after-successes.cases.toml](inputs-after-successes.cases.toml) | inputs | positive, 3 rows | 0, 1 and 10 successes |
| n/a | types | | gives `Bool` |
| [nest-in-a-condition](nest-in-a-condition.kav) | nest | positive | in a `while` condition |
| n/a | chain | | gives a `Bool`; covered by nest |
| [places-shared-by-tasks](places-shared-by-tasks.kav) | places | positive | ten tasks at once |
| [edges-after-a-refusal](edges-after-a-refusal.kav) | edges | positive | a refusal costs nothing |
| [misuse-given-a-count](misuse-given-a-count.kav) | misuse | negative | an argument it doesn't take |
| n/a | fails | | never fails |
| n/a | attack | | nothing to attack |
| n/a | recipes | | `call` uses it with `budget:` |
| n/a | stages | | no `require` |
