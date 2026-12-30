# uploads.shown

`shown(name: String) -> String`: the name a user gave, made safe to show. No folders, no control characters, no marks that turn text around (so `invoice\u{202E}gnp.exe` can't show as `invoiceexe.png`), at most 200 characters. It is only ever text to show, never a path ([package README](../../../../packages/uploads/README.md), [src/lib.kav](../../../../packages/uploads/src/lib.kav)).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-no-folders](basic-no-folders.kav) | basic | positive | the contract's first example |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 4 rows | a literal, a variable, an optional, an expression |
| [chain-shown-then-length](chain-shown-then-length.kav) | chain | positive | measured after |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 5 rows | one under, at, one past and far past 200 characters |
| [edges-a-plain-name-stays](edges-a-plain-name-stays.kav) | edges | positive | spaces and dots stay |
| [misuse-bytes-for-the-name](misuse-bytes-for-the-name.kav) | misuse | negative | bytes where text goes |
| n/a | fails | | pure, with no error type |
| [attack.cases.toml](attack.cases.toml) | attack | positive, 11 rows | climbs, Windows paths, control characters, direction marks |
