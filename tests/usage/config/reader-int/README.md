# config.Reader.int

`c.int(name, default: Int? = none, min: Int = -9_223_372_036_854_775_807, max: Int = 9_223_372_036_854_775_807) -> Int`: a whole number from `min` to `max`; spaces around it are trimmed and `_` may group digits. A value that isn't a whole number, or is out of range, is a problem, and the default (or 0) is given. Rules and messages from [config.parse.int](../parse-int/README.md). Documented in [readme config](../../../../packages/config/README.md). With other getters, sources and presence: [mix-getters.matrix.toml](../mix-getters.matrix.toml).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-port](basic-a-port.kav) | basic | positive | the README's `PORT` with a default and a range |
| [forms-range-named-in-any-order](forms-range-named-in-any-order.kav) | forms | positive | `min`, `max` and `default` named in any order, or left out |
| [inputs-limits-from-constants](inputs-limits-from-constants.kav) | inputs | positive | the range from constants |
| [nest-in-an-interpolation](nest-in-an-interpolation.kav) | nest | positive | called inside an interpolation |
| [chain-into-a-policy](chain-into-a-policy.kav) | chain | positive | its value fed to `jobs.Policy` |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 7 rows | the range's ends, spaces, `_`, below zero |
| [edges-refused.cases.toml](edges-refused.cases.toml) | edges | positive, 6 rows | one past each end, a fraction, empty, words: the default and a problem |
| [misuse-a-text-default](misuse-a-text-default.kav) | misuse | negative | the default is a number |
| [attack-a-huge-value](attack-a-huge-value.kav) | attack | positive | a 10,000-character value is shown cut to 40 characters in the problem |
