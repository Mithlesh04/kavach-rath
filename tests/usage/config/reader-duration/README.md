# config.Reader.duration

`c.duration(name, default: Duration? = none) -> Duration`: a length of time, a whole number and `ms`, `s`, `m` or `h`: `250ms`, `30s`, `5m`, `2h`. Anything else is a problem, and the default (or no time) is given. Rules and messages from [config.parse.duration](../parse-duration/README.md). Documented in [readme config](../../../../packages/config/README.md). With other getters, sources and presence: [mix-getters.matrix.toml](../mix-getters.matrix.toml).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-timeout](basic-a-timeout.kav) | basic | positive | `TIMEOUT=30s` |
| n/a | forms | | one way to write it: a method with a name and a named default |
| [inputs-a-default-worked-out](inputs-a-default-worked-out.kav) | inputs | positive | a default from an expression of `Duration`s |
| [nest-in-a-comparison](nest-in-a-comparison.kav) | nest | positive | compared with another `Duration` |
| [chain-into-milliseconds](chain-into-milliseconds.kav) | chain | positive | its `ms` given to a jobs `Policy` |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 6 rows | each unit, zero, spaces and capitals |
| [edges-refused.cases.toml](edges-refused.cases.toml) | edges | positive, 4 rows | no unit, a word, a fraction, days: the default and a problem |
| [misuse-the-default-in-seconds](misuse-the-default-in-seconds.kav) | misuse | negative | the default is a `Duration`, not a number |
