# config.parse.duration

`parse.duration(name, raw) -> Duration ! Problem`: a length of time: a whole number and `ms`, `s`, `m` or `h`, in any case, with spaces trimmed. Anything else fails with `must be a time such as 250ms, 30s, 5m or 2h, not "<raw>"`. Its examples are the contract. [Reader.duration](../reader-duration/README.md) is built on it. Documented in [parse.kav](../../../../packages/config/src/parse.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-thirty-seconds](basic-thirty-seconds.kav) | basic | positive | `30s` is 30 seconds |
| n/a | forms | | one way to write it: a function with two arguments |
| [inputs-each-unit-in-a-loop](inputs-each-unit-in-a-loop.kav) | inputs | positive | the text built from a number and each unit |
| [nest-in-a-sum](nest-in-a-sum.kav) | nest | positive | added to another `Duration` |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 6 rows | the examples, zero, capitals and spaces |
| [fails.cases.toml](fails.cases.toml) | fails | failure, 7 rows | a word, no unit, days, a fraction, below zero, too long |
| [misuse-a-number-given](misuse-a-number-given.kav) | misuse | negative | it reads text |
