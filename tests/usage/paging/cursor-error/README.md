# paging.CursorError

`paging.CursorError = Bad | WrongList | Expired`: why a cursor is refused: not one this service made (or changed), made for another list, or too old. Documented in the [paging README](../../../../packages/paging/README.md) and [src/lib.kav](../../../../packages/paging/src/lib.kav). The cursors that cause each one are in [read](../read/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-match](basic-match.kav) | basic | positive | a match gives the client's answer |
| [forms-each-variant](forms-each-variant.kav) | forms | positive | the three variants by hand |
| n/a | layout | | Made by the tool from the other cases |
| n/a | inputs | | A union: its variants are shown in forms |
| n/a | types | | No generics |
| n/a | nest | | Shown in basic-match: a match inside a catch |
| n/a | chain | | A union has no methods of its own |
| n/a | places | | Pure: no capability |
| n/a | mix | | Shown with JSON in edges-as-json |
| [edges-as-json](edges-as-json.kav) | edges | positive | written to JSON as its name |
| [misuse-not-covered](misuse-not-covered.kav) | misuse | negative | a match without Expired |
| n/a | fails | | Making one can't fail |
| n/a | recipes | | Shown in basic-match |
| n/a | stages | | Nothing in it is checked while compiling |
