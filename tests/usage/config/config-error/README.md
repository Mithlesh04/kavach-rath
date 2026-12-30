# config.ConfigError

`pub(out) type ConfigError = Invalid(problems: [Problem])`: why the settings can't be used: every problem found, in the order the settings were read. `Reader.done()` fails with it; [`describe`](../describe/README.md) writes it for the log. Each `Problem` is a name and what is wrong, never a secret's value. Documented in [readme config](../../../../packages/config/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-from-done](basic-from-done.kav) | basic | positive | `done` fails with it, holding each problem |
| [forms-made-by-name](forms-made-by-name.kav) | forms | positive | made with a list of `Problem`s |
| n/a | layout | | made by the tool from other cases |
| [mix-matched-for-a-count](mix-matched-for-a-count.kav) | mix | positive | a `match` takes out the problems to count them |
| [edges-no-problems](edges-no-problems.kav) | edges | positive | an `Invalid` with an empty list can be made |
| [misuse-problems-as-text](misuse-problems-as-text.kav) | misuse | negative | it holds `Problem`s, not lines of text |
