# uploads.save

`save(r: Request, dir: String, rules: Rules = Rules()) -> Upload ! UploadError uses Net, Fs`: reads a `multipart/form-data` form and saves each file to the folder `dir` (which must exist) under a random name, as `rules` allow. A file's kind comes from its first bytes, never its name or `content-type`. Every part counts, and plain fields count toward `max_bytes`. Each file is written under a hidden `.part-` name as it arrives; a form that breaks a rule, or is cut off, leaves nothing behind ([package README](../../../../packages/uploads/README.md), [src/lib.kav](../../../../packages/uploads/src/lib.kav), [src/lib.test.kav](../../../../packages/uploads/src/lib.test.kav)).

Every case that runs gives itself an empty `uploads/` folder with `File: uploads/`, builds its form with the [uploads_form](../../fixtures/uploads_form.kav) fixture, and says `Needs: files`. None needs the network: the form is a `Request` value.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-photo-with-a-caption](basic-a-photo-with-a-caption.kav) | basic | positive | a field kept, a photo saved under a random name |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 4 rows | default rules, rules written out, named, in variables |
| n/a | nest, chain | | its `Upload` is read in place (`.files`, `.fields`) in every case |
| [places-a-handler](places-a-handler.kav) | places | positive | in a handler: 201, or the error's status |
| [places-a-task](places-a-task.kav) | places | positive | two tasks at once |
| [places-a-test-on-a-fake-disk](places-a-test-on-a-fake-disk.kav) | places | positive | in a `test` with `Fs = fake` |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 10 rows | each limit exactly at and one under; the defaults |
| [edges-past.cases.toml](edges-past.cases.toml) | edges | failure, 8 rows | each limit one past: refused, nothing left |
| [misuse-pub-fn-without-fs](misuse-pub-fn-without-fs.kav) | misuse | negative | a `pub fn` must list `Net` and `Fs` |
| [misuse-error-not-handled](misuse-error-not-handled.kav) | misuse | negative | its error must be handled |
| n/a | fails | | what a missing folder gives is an open question (group README); a refused form is an `attack` or `edges-past` case |
| [attack.matrix.toml](attack.matrix.toml) | attack | positive, matrix (pairwise) | size at the limit × declared type × real first bytes × file count |
| [attack-a-name-that-climbs.cases.toml](attack-a-name-that-climbs.cases.toml) | attack | positive, 6 rows | a path in the file name is never a path |
| [attack-not-a-form.cases.toml](attack-not-a-form.cases.toml) | attack | positive, 5 rows | not `multipart/form-data`, or no boundary: 400 |
| [attack-a-form-cut-off](attack-a-form-cut-off.kav) | attack | positive | cut off midway: 400, the part deleted |
| [attack-a-thousand-fields-of-one-name](attack-a-thousand-fields-of-one-name.kav) | attack | positive | refused at the second, as `Twice` |
| [edges-an-empty-file-input-is-skipped](edges-an-empty-file-input-is-skipped.kav) | edges | positive | no file chosen: skipped, the caption kept |
| [recipes-save-then-serve](recipes-save-then-serve.kav) | recipes | positive | saved by `uploads`, served by `files` |
