# config.Reader.list

`c.list(name, default: [String]? = none) -> [String]`: a list written with commas: `a, b,c` is `["a", "b", "c"]`. Items are trimmed and empty ones dropped, so every text is a list and nothing is refused; a missing setting without a default is a problem and gives `[]`. Rules from [config.parse.list](../parse-list/README.md). Documented in [readme config](../../../../packages/config/README.md). With other getters, sources and presence: [mix-text-and-list.matrix.toml](../mix-text-and-list.matrix.toml).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-cors-origins](basic-cors-origins.kav) | basic | positive | the README's `CORS_ORIGINS` |
| n/a | forms | | one way to write it: a method with a name and a named default |
| [inputs-an-empty-default](inputs-an-empty-default.kav) | inputs | positive | `default: []`, as the guide writes it |
| [nest-its-length](nest-its-length.kav) | nest | positive | its length read in an interpolation |
| [chain-then-contains](chain-then-contains.kav) | chain | positive | `contains` on the list of admins |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 5 rows | the contract's examples, one item, spaces only |
| [misuse-the-default-as-text](misuse-the-default-as-text.kav) | misuse | negative | the default is a list |
