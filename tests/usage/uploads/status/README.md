# uploads.status

`status(e: UploadError) -> Int`: the status to answer `e` with. 400 for a request that isn't a form or was cut off; 413 for too large or too many; 415 for a kind not allowed; 500 for a file that couldn't be saved ([package README](../../../../packages/uploads/README.md), [src/lib.kav](../../../../packages/uploads/src/lib.kav)).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-too-large](basic-too-large.kav) | basic | positive | 413 |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 3 rows | a literal, a variable, a call |
| [nest-in-the-answer](nest-in-the-answer.kav) | nest | positive | inside `http.text` |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 6 rows | every variant's status |
| [misuse-a-status-for-the-error](misuse-a-status-for-the-error.kav) | misuse | negative | a number where the error goes |
| n/a | fails | | pure, with no error type |
| n/a | attack | | it maps the program's own errors; the 5xx answer's body is the app's choice |
