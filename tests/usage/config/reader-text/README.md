# config.Reader.text

`c.text(name: String, default: String? = none) -> String`: the text of setting `name`, or `default`; with no default, a missing setting is a problem (`is not set`) and the stand-in is `""`. Documented in [readme config](../../../../packages/config/README.md) and [guide 9](../../../../docs/guide/09-settings-and-data.md#settings). With other getters, sources and presence: [mix-text-and-list.matrix.toml](../mix-text-and-list.matrix.toml).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-an-address](basic-an-address.kav) | basic | positive | the guide's `DB_ADDRESS` with its default |
| [forms-default-named-or-left-out](forms-default-named-or-left-out.kav) | forms | positive | with a default, and without one |
| [inputs-the-name-from-a-constant](inputs-the-name-from-a-constant.kav) | inputs | positive | the name and default from constants |
| [nest-in-a-record](nest-in-a-record.kav) | nest | positive | called inside a settings record's fields |
| [chain-then-split](chain-then-split.kav) | chain | positive | its text split by the caller |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 3 rows | Japanese text, a URL with `=` and `#`, and a value with spaces inside |
| [misuse-a-number-default](misuse-a-number-default.kav) | misuse | negative | the default is text |
