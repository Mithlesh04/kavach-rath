# url.UrlError

`url.UrlError = BadEscape(at: Int) | NotText | NulByte`: why a piece of a URL can't be decoded: a `%` not followed by two hexadecimal digits (with the place of the `%`), bytes that are not UTF-8, or an escaped byte 0. Documented in [src/lib.kav](../../../../packages/url/src/lib.kav) and the [url README](../../../../packages/url/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-match-the-reason](basic-match-the-reason.kav) | basic | positive | a match says why decoding failed |
| [forms-each-variant](forms-each-variant.kav) | forms | positive | each variant written with its type's name |
| n/a | layout | | Made by the tool from the other cases |
| n/a | inputs | | A union: its variants are shown in forms |
| n/a | types | | No generics |
| n/a | nest | | Shown in [query/fails.cases.toml](../query/fails.cases.toml) |
| n/a | chain | | A union has no methods of its own |
| n/a | places | | Pure: no capability |
| [mix-as-json](mix-as-json.kav) | mix | positive | written to JSON as every union is |
| [edges-compare](edges-compare.kav) | edges | positive | equal only at the same place; `is` checks the variant |
| [edges-where](edges-where.cases.toml) | edges | positive | `at` counts bytes, from the start of the name or value (6 rows) |
| [misuse-match-misses-a-variant](misuse-match-misses-a-variant.kav) | misuse | negative | a match that misses NulByte |
| [misuse-variant-without-type](misuse-variant-without-type.kav) | misuse | negative | a variant written without its type |
| n/a | fails | | Making one can't fail |
| n/a | recipes | | Shown in [decode/recipes-file-name-from-a-link](../decode/recipes-file-name-from-a-link.kav) |
| n/a | stages | | Nothing in it is checked while compiling |
