# files.matches

`matches(header: String?, tag: String) -> Bool`: whether an `if-none-match` header names `tag`, compared weakly (`W/"1-2"` and `"1-2"` are the same), or is `*`. A missing header names nothing ([src/lib.kav](../../../../packages/files/src/lib.kav)). [`serve`](../serve/README.md) answers 304 when it is true.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-the-same-tag](basic-the-same-tag.kav) | basic | positive | the contract's first example |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 3 rows | a literal, the request's header, an optional variable |
| [nest-a-304-check](nest-a-304-check.kav) | nest | positive | inside a handler's `if` |
| n/a | chain | | it gives a `Bool`; [etag's chain](../etag/chain-tag-then-match.kav) feeds it |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 8 rows | weak, strong, lists, `*`, another tag, none |
| [misuse-tag-missing](misuse-tag-missing.kav) | misuse | negative | the tag can't be `none` |
| n/a | fails | | pure, gives a `Bool` |
| n/a | attack | | a forged tag only gets the client a 304 for a file it names; no rule of the docs covers more |
