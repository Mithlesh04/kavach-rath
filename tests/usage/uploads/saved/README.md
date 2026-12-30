# uploads.Saved

`Saved { field: String, shown_name: String, kind: Kind, path: String, size: Int }`: a file saved by [`save`](../save/README.md). The form field it came in, the name the user gave (only to show; it is never a path), its kind, where it was saved, its size ([package README](../../../../packages/uploads/README.md), [src/lib.kav](../../../../packages/uploads/src/lib.kav)). The values `save` gives are in its cases.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-what-a-saved-file-holds](basic-what-a-saved-file-holds.kav) | basic | positive | every field |
| [forms.cases.toml](forms.cases.toml) | forms | positive, 3 rows | qualified, imported, `with` |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 3 rows | an empty file, no name to show, a large file |
| [misuse-missing-kind](misuse-missing-kind.kav) | misuse | negative | every field is needed |
| n/a | attack | | a record; `save` fills it, as its attack cases show |
