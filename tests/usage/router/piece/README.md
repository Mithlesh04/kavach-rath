# router.pattern.Piece

`Piece = Static(text: String) | Param(name: String) | Rest(name: String)`, in the module `pattern` of the `router` package: one piece of a route pattern between two `/`: fixed text, a named piece (`:id`) or the rest of the path (`*path`, last). It is `pub(out)`, but the parser that makes pieces (`parse`) is only `pub`, so another package can only write pieces by hand. Documented in [src/pattern.kav](../../../../packages/router/src/pattern.kav) and [decision 0004](../../../../docs/decisions/0004-route-patterns-with-colon.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-write-a-pattern-back](basic-write-a-pattern-back.kav) | basic | positive | a match writes pieces back as a pattern |
| [forms-each-variant](forms-each-variant.kav) | forms | positive | the three kinds of piece |
| n/a | layout | | Made by the tool from the other cases |
| n/a | inputs | | A union: its variants are shown in forms |
| n/a | types | | No generics |
| n/a | nest | | Shown in basic: a match inside map's lambda |
| n/a | chain | | A union has no methods of its own |
| n/a | places | | Pure: no capability |
| n/a | mix | | Nothing public gives or takes a Piece yet (see the group's Open questions) |
| [edges-compare](edges-compare.kav) | edges | positive | kinds differ even with the same text; empty text |
| [misuse-parse-not-offered](misuse-parse-not-offered.kav) | misuse | negative | the parser is not offered to other packages |
| [misuse-not-covered](misuse-not-covered.kav) | misuse | negative | a match without Rest |
| n/a | fails | | Making one can't fail |
| n/a | recipes | | Nothing public gives or takes a Piece yet |
| n/a | stages | | Nothing in it is checked while compiling |
