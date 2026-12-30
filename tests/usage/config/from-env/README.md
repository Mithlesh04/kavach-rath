# config.from_env

`from_env() -> Reader uses Env`: a reader of the process's environment, and of the `.env` file Kavach reads (Kavach spec 10.13). Secrets are read with Kavach's `env` and stay secret; other values are revealed in one place. Needs `Env`, granted as `config = { …, can = ["Env"] }`. Documented in [readme config](../../../../packages/config/README.md) and [guide 9](../../../../docs/guide/09-settings-and-data.md#settings).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-port-from-the-environment](basic-a-port-from-the-environment.kav) | basic | positive | `SHOP_PORT=9000` read as a number |
| n/a | forms | | one way to write it: a function with no arguments |
| n/a | inputs | | it takes no arguments; its input is the environment (below) |
| [chain-a-whole-settings-record](chain-a-whole-settings-record.kav) | chain | positive | the guide's `load()`, every problem at once |
| [places-in-main](places-in-main.kav) | places | positive | `main` loads the settings and stops with exit code 2 when they are wrong |
| [places-in-a-test](places-in-a-test.kav) | places | positive | a test that says `uses Env` |
| [places-in-a-task](places-in-a-task.kav) | places | positive | read in a spawned task |
| n/a | places | | a handler: settings are read once at start (guide 9), and handlers get them from the app's state |
| [mix-a-dot-env-file](mix-a-dot-env-file.kav) | mix | positive | a value from `.env` beside `kavach.toml` |
| [mix-the-environment-beats-the-file](mix-the-environment-beats-the-file.kav) | mix | positive | the real environment wins over `.env` |
| [edges-nothing-set](edges-nothing-set.kav) | edges | positive | unset variables take their defaults, or are noted |
| [misuse-without-env](misuse-without-env.kav) | misuse | negative | a `pub fn` that reads settings must say `uses Env` |
| [misuse-a-name-given](misuse-a-name-given.kav) | misuse | negative | it takes no arguments: names go to the getters |
| n/a | fails | | it can't fail: problems are noted by the getters |
