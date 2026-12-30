# url.Pair

`url.Pair { pub name: String, pub value: String }`: one `name=value` of a query string, both decoded. `url.query` gives a list of them. Documented in [src/lib.kav](../../../../packages/url/src/lib.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-name-and-value](basic-name-and-value.kav) | basic | positive | a pair from query holds its decoded name and value |
| [forms-literal](forms-literal.kav) | forms | positive | made with both fields, by short name or through the package |
| n/a | layout | | Made by the tool from the other cases |
| n/a | inputs | | A record: its fields are shown in forms |
| n/a | types | | Two `String` fields, no generics |
| n/a | nest | | Shown in [query/chain-pick-one](../query/chain-pick-one.kav) |
| n/a | chain | | Shown in [query/chain-pick-one](../query/chain-pick-one.kav) |
| n/a | places | | Pure: no capability |
| n/a | mix | | Shown in [query/recipes-read-search-filters](../query/recipes-read-search-filters.kav) |
| [edges-empty-text](edges-empty-text.kav) | edges | positive | empty fields, and the pair as JSON |
| [misuse-missing-value](misuse-missing-value.kav) | misuse | negative | value left out |
| [misuse-change-a-const](misuse-change-a-const.kav) | misuse | negative | a field changed on a const |
| n/a | fails | | Making one can't fail: it has no invariant |
| n/a | recipes | | Shown in [query/recipes-read-search-filters](../query/recipes-read-search-filters.kav) |
| n/a | stages | | Nothing in it is checked while compiling |
