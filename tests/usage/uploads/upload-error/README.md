# uploads.UploadError

`UploadError = NotAForm | TooLarge | TooMany | NotAllowed(field: String) | Twice(field: String) | CutOff | CantSave`: why an upload was refused. Not a form; too large (all together, or one field); too many files or fields; a file of a kind not allowed, with its field; a field given twice; a form cut off; a file that couldn't be saved ([package README](../../../../packages/uploads/README.md), [src/lib.kav](../../../../packages/uploads/src/lib.kav)). [`status`](../status/README.md) gives each its HTTP status; [`save`](../save/README.md) gives each when its rule is broken.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-too-large-is-413](basic-too-large-is-413.kav) | basic | positive | `TooLarge` and its status |
| [forms.cases.toml](forms.cases.toml) | forms | positive, 6 rows | every variant, qualified and imported |
| [edges-every-variant-matched](edges-every-variant-matched.kav) | edges | positive | all six in one `match` |
| [misuse-match-misses-cant-save](misuse-match-misses-cant-save.kav) | misuse | negative | a `match` must cover every variant |
| [misuse-not-allowed-without-its-field](misuse-not-allowed-without-its-field.kav) | misuse | negative | `NotAllowed` needs its field |
| n/a | attack | | the forms that give each variant are [save](../save/README.md)'s attack cases |
