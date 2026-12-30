# config.describe

`describe(error: ConfigError) -> String`: every problem as one text, one per line, for the log when start fails: `settings are not right:` and then each problem indented by two spaces, as `<NAME> <problem>`. Its example is the contract. A secret's value is never in it. Documented in [readme config](../../../../packages/config/README.md) and [guide 9](../../../../docs/guide/09-settings-and-data.md#settings).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-one-problem](basic-one-problem.kav) | basic | positive | the example: `PORT is not set` |
| n/a | forms | | one way to write it: a function with one argument |
| [inputs-an-error-made-by-hand](inputs-an-error-made-by-hand.kav) | inputs | positive | a `ConfigError` made with `Problem`s, and one from `done` |
| [nest-in-a-catch](nest-in-a-catch.kav) | nest | positive | called inside the `catch` of `done` |
| [chain-lines-of-the-text](chain-lines-of-the-text.kav) | chain | positive | its text split into lines |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 3 rows | no problems, one, and many in order |
| [misuse-a-problem-given](misuse-a-problem-given.kav) | misuse | negative | it takes the `ConfigError`, not one `Problem` |
| [attack-a-secret-is-never-described](attack-a-secret-is-never-described.kav) | attack | positive | with every setting wrong, the text names the secret but never holds its value |
