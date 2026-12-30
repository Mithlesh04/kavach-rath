# config.parse.int

`parse.int(name, raw, min, max) -> Int ! Problem`: a whole number from `min` to `max`. Spaces around it are trimmed and `_` may group digits (`10_000`). Text that isn't a whole number fails with `must be a whole number, not "<raw>"`; a number out of range with `must be from <min> to <max>, not <n>`. Pure: its examples are the contract, and generated tests check them. [Reader.int](../reader-int/README.md) is built on it. Documented in [parse.kav](../../../../packages/config/src/parse.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-port](basic-a-port.kav) | basic | positive | `" 8080 "` is 8080 |
| n/a | forms | | one way to write it: a function with four arguments |
| [inputs-from-a-command-line](inputs-from-a-command-line.kav) | inputs | positive | text from a program's arguments |
| [nest-in-arithmetic](nest-in-arithmetic.kav) | nest | positive | its value used in a sum |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 6 rows | the examples, the ends of the range, below zero |
| [fails.cases.toml](fails.cases.toml) | fails | failure, 5 rows | the problem each refused text gives |
| [misuse-the-range-left-out](misuse-the-range-left-out.kav) | misuse | negative | `min` and `max` have no defaults here |
