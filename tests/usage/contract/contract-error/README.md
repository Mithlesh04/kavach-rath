# contract.ContractError

`contract.ContractError = MissingPiece(name: String) | BadPiece(name: String) | NotInQuery(name: String) | NotARecord`: why an input can't be sent: a named piece of the path it has no value for, a piece of `.`, `..` or with an empty segment, a value that can't go in a query string, or an input that isn't a record. Documented in [src/lib.kav](../../../../packages/contract/src/lib.kav). The inputs that cause each one are in [parts](../parts/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-match](basic-match.kav) | basic | positive | a match says why |
| [forms-each-variant](forms-each-variant.kav) | forms | positive | each variant by hand |
| n/a | layout | | Made by the tool from the other cases |
| n/a | inputs | | A union: its variants are shown in forms |
| n/a | types | | No generics |
| n/a | nest | | Shown in basic-match: a match inside a catch |
| n/a | chain | | A union has no methods of its own |
| n/a | places | | Pure: no capability |
| [mix-as-a-problem](mix-as-a-problem.kav) | mix | positive | turned into a problem with `problem.of_error` |
| [edges-compare](edges-compare.kav) | edges | positive | equal only with the same variant and name |
| [misuse-not-covered](misuse-not-covered.kav) | misuse | negative | a match without NotARecord |
| n/a | fails | | Making one can't fail |
| n/a | recipes | | Shown in [parts/recipes-build-a-client-request](../parts/recipes-build-a-client-request.kav) |
| n/a | stages | | Nothing in it is checked while compiling |
