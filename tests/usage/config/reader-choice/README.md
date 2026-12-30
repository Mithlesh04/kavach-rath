# config.Reader.choice

`c.choice(name, choices: [String], default: String? = none) -> String`: one of `choices`, in any case, given as the choice is written in the list. Anything else is a problem that lists the choices, and the default (or `""`) is given. Rules and messages from [config.parse.choice](../parse-choice/README.md). Documented in [readme config](../../../../packages/config/README.md). With other getters, sources and presence: [mix-getters.matrix.toml](../mix-getters.matrix.toml).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-log-level](basic-a-log-level.kav) | basic | positive | `LOG_LEVEL=Info` read as `info` |
| n/a | forms | | one way to write it: choices second, the default named |
| [inputs-choices-from-a-constant](inputs-choices-from-a-constant.kav) | inputs | positive | the choices kept in a module constant |
| [nest-in-a-match](nest-in-a-match.kav) | nest | positive | the value a `match` looks at |
| [chain-then-upper](chain-then-upper.kav) | chain | positive | the choice written in capitals for a header |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 4 rows | any case, spaces, one choice, a choice written with capitals |
| [edges-refused.cases.toml](edges-refused.cases.toml) | edges | positive, 3 rows | a word not listed, empty, a prefix: the default and a problem |
| [misuse-one-choice-as-text](misuse-one-choice-as-text.kav) | misuse | negative | the choices are a list |
