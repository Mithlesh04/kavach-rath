# auth.format_version

`auth.format_version = 1`: the version of the `auth` package's token and cookie formats, a constant in [packages/auth/src/lib.kav](../../../../packages/auth/src/lib.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-the-version](basic-the-version.kav) | basic | positive | its value |
| n/a | forms | | one constant |
| n/a | layout | | made by the tool from other cases |
| n/a | inputs | | a constant takes nothing |
| n/a | types | | an `Int` |
| [nest-in-a-stored-record](nest-in-a-stored-record.kav) | nest | positive | inside a record literal |
| n/a | chain | | covered by nest |
| n/a | places | | the same everywhere |
| [edges-compared-with-a-stored-version](edges-compared-with-a-stored-version.kav) | edges | positive | compared with 1, 0 and 2 |
| [misuse-assigned](misuse-assigned.kav) | misuse | negative | a new value assigned |
| n/a | fails | | never fails |
| n/a | recipes | | the doc doesn't say how a later format reads older values (Open questions) |
| n/a | stages | | known while compiling everywhere |
