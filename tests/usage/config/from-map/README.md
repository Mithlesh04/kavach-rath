# config.from_map

`from_map(values: {String: String}) -> Reader`: a reader of fixed values, for tests and tools. Its example: `from_map({"PORT": "80"}).int("PORT") == 80`. Secrets come from the map too, never from the environment. Documented in [readme config](../../../../packages/config/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-port](basic-a-port.kav) | basic | positive | the example: `PORT` 80 read as a number |
| n/a | forms | | one way to write it: a function with one argument |
| [inputs-a-dict-built-in-code](inputs-a-dict-built-in-code.kav) | inputs | positive | a literal, an empty dict, and one built in a loop |
| [chain-read-then-done](chain-read-then-done.kav) | chain | positive | a reader made, read and checked in one flow |
| [places-in-a-test](places-in-a-test.kav) | places | positive | a settings loader tested with fixed values |
| [edges-an-empty-map](edges-an-empty-map.kav) | edges | positive | every getter without a default notes `is not set` |
| [edges-names-are-exact](edges-names-are-exact.kav) | edges | positive | `port` is not `PORT` |
| [edges-the-environment-is-not-read](edges-the-environment-is-not-read.kav) | edges | positive | a variable set in the environment is not seen |
| [misuse-a-list-of-pairs](misuse-a-list-of-pairs.kav) | misuse | negative | it takes a dict |
| [misuse-numbers-as-values](misuse-numbers-as-values.kav) | misuse | negative | values are text, as the environment's are |
| n/a | fails | | it can't fail: problems are noted by the getters |
