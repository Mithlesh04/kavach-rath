# config.parse.list

`parse.list(raw) -> [String]`: the items of a comma-separated list, trimmed, with empty ones dropped. It never fails. Its examples are the contract: `list("a, b,,c ")` is `["a", "b", "c"]` and `list("")` is `[]`. [Reader.list](../reader-list/README.md) is built on it. Documented in [parse.kav](../../../../packages/config/src/parse.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-three-items](basic-three-items.kav) | basic | positive | the contract's first example |
| n/a | forms | | one way to write it: a function with one argument |
| [inputs-text-built-in-code](inputs-text-built-in-code.kav) | inputs | positive | text joined in code, then read back |
| [chain-then-map](chain-then-map.kav) | chain | positive | its items mapped to capitals |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 5 rows | empty, commas only, one item, Japanese, spaces inside |
| [misuse-a-list-given](misuse-a-list-given.kav) | misuse | negative | it reads text |
| n/a | fails | | it never fails: every text is a list |
