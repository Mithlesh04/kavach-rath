# url.query

`url.query(text: String) -> [Pair] ! UrlError`: the `name=value` pairs of a query string such as `a=1&b=x%20y`, in order, both decoded (a `+` is a space). A piece without `=` has an empty value; empty pieces are skipped. Documented in the [url README](../../../../packages/url/README.md) and [src/lib.kav](../../../../packages/url/src/lib.kav). Its `example` clauses are not copied here.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-two-pairs](basic-two-pairs.kav) | basic | positive | two pairs, in order |
| n/a | forms | | One way to write it: a function call |
| n/a | layout | | Made by the tool from the other cases |
| [inputs-after-question-mark](inputs-after-question-mark.kav) | inputs | positive | the text after a target's ? |
| n/a | types | | Takes `String`, gives `[Pair]`, no generics |
| [nest-count](nest-count.kav) | nest | positive | the result counted inside a print |
| [chain-pick-one](chain-pick-one.kav) | chain | positive | filtered by name, values taken |
| n/a | places | | Pure: no capability, so no place changes what it does |
| n/a | mix | | Shown with paging in [paging/size](../../paging/size/README.md) and [paging/read](../../paging/read/README.md) |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 10 rows | repeated names, empty pieces, flags, encoded names, escaped & and = |
| [misuse-index-without-try](misuse-index-without-try.kav) | misuse | negative | indexing a result that can fail |
| [misuse-key-field](misuse-key-field.kav) | misuse | negative | a field the pair doesn't have |
| [fails.cases.toml](fails.cases.toml) | fails | failure, 4 rows | bad escapes and bytes that aren't UTF-8 fail the whole string |
| [attack.cases.toml](attack.cases.toml) | attack | failure, 4 rows | a byte 0 and overlong UTF-8 refused |
| [recipes-read-search-filters](recipes-read-search-filters.kav) | recipes | positive | a search page's filters from its query |
| n/a | stages | | No compile-time check: a literal argument runs as a worked-out one |
