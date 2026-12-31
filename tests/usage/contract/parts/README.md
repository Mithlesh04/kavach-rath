# contract.parts

`contract.parts(method: String, pattern: String, input: Json) -> Parts ! ContractError`: where an input's fields go: named pieces into the path, percent-encoded; for `GET` and `DELETE`, the rest into the query string; for the others, the rest as the JSON body. Documented in the [contract README](../../../../packages/contract/README.md) and [src/lib.kav](../../../../packages/contract/src/lib.kav); the `client` package calls it for every request. Its `example` clauses are not copied here.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-get-with-id](basic-get-with-id.kav) | basic | positive | a named piece into the path; no body |
| n/a | forms | | One way to write it: a function call |
| n/a | layout | | Made by the tool from the other cases |
| [inputs-typed-record](inputs-typed-record.kav) | inputs | positive | a typed record turned into JSON |
| [inputs-query-for-get](inputs-query-for-get.kav) | inputs | positive | other fields into the query |
| n/a | types | | Takes `Json`, gives `Parts` |
| [nest-path-in-a-url](nest-path-in-a-url.kav) | nest | positive | the path joined to a service's address |
| n/a | chain | | Gives a record without methods; nest covers it |
| n/a | places | | Pure: no capability |
| n/a | mix | | Shown with url's encoding in edges-values, with route in recipes |
| [edges.matrix.toml](edges.matrix.toml) | edges | positive, matrix (full) | 5 methods × 4 pattern shapes: path, query or body |
| [edges-values.cases.toml](edges-values.cases.toml) | edges | positive, 7 rows | numbers, `true`, spaces, Unicode, `%` in a path piece |
| [edges-details.cases.toml](edges-details.cases.toml) | edges | positive, 5 rows | a rest piece's `/`, `null` left out, query names and values encoded |
| [edges-list-in-query](edges-list-in-query.kav) | edges | positive | a list field as repeated query pairs |
| [misuse-input-not-json](misuse-input-not-json.kav) | misuse | negative | a record where Json goes |
| [misuse-missing-try](misuse-missing-try.kav) | misuse | negative | a result that can fail used without try |
| [fails.cases.toml](fails.cases.toml) | fails | failure, 14 rows | missing and empty pieces, `.`, `..` and empty segments, values that can't go in a query, inputs that aren't records |
| [attack-value-cannot-add-a-segment](attack-value-cannot-add-a-segment.kav) | attack | positive | `/`, `?` and `#` stay inside their piece |
| [attack-a-value-cannot-add-a-parameter](attack-a-value-cannot-add-a-parameter.kav) | attack | positive | `&` and `=` in a query value stay in it |
| [recipes-build-a-client-request](recipes-build-a-client-request.kav) | recipes | positive | method, URL and body from a route and a typed input |
| n/a | stages | | It has no contract to check while compiling |
