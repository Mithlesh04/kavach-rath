# config

Usage cases for the `config` package: typed settings from the environment and the `.env` file Kavach reads, read once at start into one record, with every problem reported at once, and secrets that never print ([readme config](../../../packages/config/README.md), [guide 9](../../../docs/guide/09-settings-and-data.md#settings)). Cases read fixed values with `from_map`, or the environment their `Env:` header or `File: .env` sets; setting names start with `SHOP_` where the real environment is read. Cases count hand-written files plus table rows; a matrix counts once.

| Item or file | Kind | Cases | About |
|---|---|---|---|
| [mix-getters.matrix.toml](mix-getters.matrix.toml) | matrix | 1 matrix | `int`, `bool`, `choice`, `duration` × a map or the environment × set, bad or missing, with or without a default |
| [mix-text-and-list.matrix.toml](mix-text-and-list.matrix.toml) | matrix | 1 matrix | `text` and `list` × a map or the environment × set or missing, with or without a default |
| [config-error](config-error/README.md) | union | 5 | `config.ConfigError`: every problem found |
| [reader](reader/README.md) | type | 5 | `config.Reader`: reads settings by name, notes problems |
| [reader-text](reader-text/README.md) | method | 9 | `config.Reader.text` |
| [reader-int](reader-int/README.md) | method | 20 | `config.Reader.int`: a whole number in a range; a huge value attacked |
| [reader-bool](reader-bool/README.md) | method | 17 | `config.Reader.bool` |
| [reader-list](reader-list/README.md) | method | 10 | `config.Reader.list` |
| [reader-choice](reader-choice/README.md) | method | 12 | `config.Reader.choice` |
| [reader-duration](reader-duration/README.md) | method | 15 | `config.Reader.duration` |
| [reader-secret-text](reader-secret-text/README.md) | method | 17 | `config.Reader.secret_text`: secrets kept secret; attacks |
| [reader-done](reader-done/README.md) | method | 6 | `config.Reader.done`: every problem at once |
| [from-env](from-env/README.md) | function | 10 | `config.from_env`: the environment and `.env` |
| [from-map](from-map/README.md) | function | 9 | `config.from_map`: fixed values, for tests |
| [describe](describe/README.md) | function | 9 | `config.describe`: the problems as one text, never a secret |
| [parse-problem](parse-problem/README.md) | type | 4 | `config.parse.Problem`: a name and what is wrong |
| [parse-shown](parse-shown/README.md) | function | 11 | `config.parse.shown`: at most 40 characters of a value |
| [parse-int](parse-int/README.md) | function | 15 | `config.parse.int` |
| [parse-bool](parse-bool/README.md) | function | 16 | `config.parse.bool` |
| [parse-list](parse-list/README.md) | function | 9 | `config.parse.list` |
| [parse-choice](parse-choice/README.md) | function | 9 | `config.parse.choice` |
| [parse-duration](parse-duration/README.md) | function | 17 | `config.parse.duration` |

## Open questions

- **An empty text setting.** A secret set but empty is a problem; is a `text` setting set but empty one too? The docs don't say (the code gives `""` with no problem). No case is written.
- **`done` called twice.** Its notes aren't cleared, so a second call fails again; this isn't documented. No case is written.
- **Where `main`'s error goes.** Kavach 5 says a `ConfigError` returned from `main` is printed as `error: …`, but not on which stream, so [fails-the-error-value](reader-done/fails-the-error-value.kav) checks the exit code only.
- **Matrices that span items.** The two matrices take `item` from an axis field (`{type.item}`), which the format documents for tables only.
