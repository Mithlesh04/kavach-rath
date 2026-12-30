# client.budget.Budget.success

`Budget.success(self)`: counts a successful call: a tenth of a token back, never past the top. Atomic: shared by every task and core. Documented in [the client README](../../../../packages/client/README.md) and [packages/client/src/budget.kav](../../../../packages/client/src/budget.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-successes-refill](basic-successes-refill.kav) | basic | positive | ten successes after an outage |
| n/a | forms | | one method form |
| n/a | layout | | made by the tool from other cases |
| [inputs-from-many-tasks](inputs-from-many-tasks.kav) | inputs | positive | ten tasks at once |
| n/a | types | | gives nothing |
| n/a | nest, chain | | gives no value |
| n/a | places | | tasks: inputs |
| [edges-never-past-the-top](edges-never-past-the-top.kav) | edges | positive | a full budget stays full |
| [misuse-used-as-a-value](misuse-used-as-a-value.kav) | misuse | negative | its result kept |
| n/a | fails | | never fails |
| n/a | attack | | nothing to attack |
| n/a | recipes | | `call` uses it with `budget:` |
| n/a | stages | | no `require` |
