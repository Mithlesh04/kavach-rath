# config.Reader.bool

`c.bool(name, default: Bool? = none) -> Bool`: `true` or `false`, and also `1`/`0`, `yes`/`no`, `on`/`off`, in any case, with spaces around trimmed. Anything else is a problem, and the default (or `false`) is given. Rules and messages from [config.parse.bool](../parse-bool/README.md). Documented in [readme config](../../../../packages/config/README.md). With other getters, sources and presence: [mix-getters.matrix.toml](../mix-getters.matrix.toml).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-debug-on](basic-debug-on.kav) | basic | positive | `DEBUG=true` |
| n/a | forms | | one way to write it: a method with a name and a named default |
| [inputs-a-default-from-another-setting](inputs-a-default-from-another-setting.kav) | inputs | positive | the default worked out from another setting |
| [nest-in-an-if](nest-in-an-if.kav) | nest | positive | the condition of an `if` |
| n/a | chain | | it gives a `Bool` |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 9 rows | every spelling, any case, with spaces |
| [edges-refused.cases.toml](edges-refused.cases.toml) | edges | positive, 4 rows | `maybe`, `2`, `y`, empty: the default and a problem |
| [misuse-the-default-as-text](misuse-the-default-as-text.kav) | misuse | negative | the default is a `Bool` |
