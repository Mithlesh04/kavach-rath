# files.etag

`etag(size: Int, modified_ms: Int) -> String`: a weak entity tag from a file's size and last change, `W/"size-modified"` ([src/lib.kav](../../../../packages/files/src/lib.kav)). [`serve`](../serve/README.md) sends it on every file.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-size-and-time](basic-size-and-time.kav) | basic | positive | the contract's example |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 4 rows | a literal, a variable, an expression, a length |
| [nest-in-a-header](nest-in-a-header.kav) | nest | positive | inside a `Header` |
| [chain-tag-then-match](chain-tag-then-match.kav) | chain | positive | fed to `matches` |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 3 rows | zero, a large file, one |
| [misuse-size-as-text](misuse-size-as-text.kav) | misuse | negative | text where a number goes |
| n/a | fails | | pure, with no error type |
| n/a | attack | | it reads the file's own facts; a negative size or time is an open question (group README) |
