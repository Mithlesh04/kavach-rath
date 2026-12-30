# uploads.Upload

`Upload { fields: {String: String}, files: [Saved] }`: what a form held, its plain fields and its saved files. [`save`](../save/README.md) gives it ([package README](../../../../packages/uploads/README.md)).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-fields-and-files](basic-fields-and-files.kav) | basic | positive | a field and a file |
| [forms.cases.toml](forms.cases.toml) | forms | positive, 3 rows | empty, imported, `with` |
| [edges-a-field-not-sent](edges-a-field-not-sent.kav) | edges | positive | a missing field read with `get` |
| [misuse-fields-as-a-list](misuse-fields-as-a-list.kav) | misuse | negative | a list where a dictionary goes |
| n/a | attack | | a record; `save` fills it |
