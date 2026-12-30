# config.parse.bool

`parse.bool(name, raw) -> Bool ! Problem`: `true` for `true`, `1`, `yes`, `on`; `false` for `false`, `0`, `no`, `off`; in any case, with spaces trimmed. Anything else fails with `must be true or false, not "<raw>"`. Its examples are the contract. [Reader.bool](../reader-bool/README.md) is built on it. Documented in [parse.kav](../../../../packages/config/src/parse.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-yes](basic-yes.kav) | basic | positive | `YES` is true |
| n/a | forms | | one way to write it: a function with two arguments |
| [inputs-each-word-of-a-list](inputs-each-word-of-a-list.kav) | inputs | positive | words from a list, in a loop |
| [nest-in-a-condition](nest-in-a-condition.kav) | nest | positive | the condition of an `if` |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 8 rows | every spelling of true and false |
| [fails.cases.toml](fails.cases.toml) | fails | failure, 4 rows | words that are neither |
| [misuse-a-bool-given](misuse-a-bool-given.kav) | misuse | negative | it reads text |
