# uploads.extension

`extension(kind: Kind) -> String`: the extension a saved file of `kind` gets. Its `example` gives `jpg` for `Jpeg`, and the package's test of a saved photo shows `.png` for `Png` ([src/lib.kav](../../../../packages/uploads/src/lib.kav), [src/lib.test.kav](../../../../packages/uploads/src/lib.test.kav)).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-jpeg](basic-a-jpeg.kav) | basic | positive | `jpg` |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 3 rows | a literal, a variable, `sniff`'s result |
| [nest-in-a-file-name](nest-in-a-file-name.kav) | nest | positive | inside a file name |
| [edges-a-png](edges-a-png.kav) | edges | positive | `png` |
| [misuse-a-name-for-the-kind](misuse-a-name-for-the-kind.kav) | misuse | negative | a user's file name where a `Kind` goes |
| n/a | fails | | pure, with no error type |
| n/a | attack | | it takes a `Kind`, which only `sniff` gives from outside input |

The endings of `Gif`, `Webp` and `Pdf` are not documented (group README, Open questions), so no case states them.
