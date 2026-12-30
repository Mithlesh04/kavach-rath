# config.parse.choice

`parse.choice(name, raw, choices) -> String ! Problem`: `raw` when it is one of `choices`, in any case and with spaces trimmed, given as the choice is written in the list. Anything else fails with `must be one of <choices joined by ", ">, not "<raw>"`. Its examples are the contract. [Reader.choice](../reader-choice/README.md) is built on it. Documented in [parse.kav](../../../../packages/config/src/parse.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-info](basic-info.kav) | basic | positive | `Info` is `info` |
| n/a | forms | | one way to write it: a function with three arguments |
| [inputs-choices-from-a-union](inputs-choices-from-a-union.kav) | inputs | positive | the choices written from a union's variants |
| [nest-in-an-if](nest-in-an-if.kav) | nest | positive | compared inside an `if` expression |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 3 rows | capitals, spaces, the list's own spelling |
| [fails.cases.toml](fails.cases.toml) | fails | failure, 2 rows | not listed, and empty |
| [misuse-choices-as-text](misuse-choices-as-text.kav) | misuse | negative | the choices are a list |
