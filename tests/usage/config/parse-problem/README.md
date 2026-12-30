# config.parse.Problem

`pub(out) type Problem { name: String, problem: String }`: what is wrong with one setting: its name and the problem, written so that `name` and `problem` read as a sentence (`PORT is not set`). It never holds a secret's value; other values are shown at most 40 characters long ([shown](../parse-shown/README.md)). `ConfigError.Invalid` holds a list of them. Documented in [parse.kav](../../../../packages/config/src/parse.kav) and [readme config](../../../../packages/config/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-from-a-parse](basic-from-a-parse.kav) | basic | positive | the problem `parse.int` fails with |
| [forms-made-by-name](forms-made-by-name.kav) | forms | positive | made with both fields named, and printed |
| n/a | layout | | made by the tool from other cases |
| [edges-read-as-a-sentence](edges-read-as-a-sentence.kav) | edges | positive | name and problem joined read as one line of `describe` |
| [misuse-a-field-left-out](misuse-a-field-left-out.kav) | misuse | negative | both fields are needed |
