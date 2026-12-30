# uploads.sweep

`sweep(dir: String, before_ms: Int) -> Int ! FsError uses Fs`: removes the `.part-` files in `dir` last changed before `before_ms` (a moment, as `time.now_ms()` gives), which a crash in the middle of an upload can leave, and gives how many it removed. Other files, and folders, stay. Call it at start, with a time an hour or so ago ([package README](../../../../packages/uploads/README.md), [src/lib.kav](../../../../packages/uploads/src/lib.kav)).

Cases never read the clock: each takes its moments from the files it was given (`fs.info(...).modified_ms`), so the result holds whenever it runs.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-an-old-part-file](basic-an-old-part-file.kav) | basic | positive | one part removed |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 3 rows | the folder as a literal, a variable, a call |
| [nest-at-start](nest-at-start.kav) | nest | positive | inside a template, its error caught |
| [places-a-test-on-a-fake-disk](places-a-test-on-a-fake-disk.kav) | places | positive | in a `test` with `Fs = fake` |
| n/a | places | | a handler or a task: the README says to call it at start, in `main` as every case here does |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 3 rows | before 1970, exactly at the change, one moment after; other files and a `.part-` folder stay |
| [edges-an-empty-folder](edges-an-empty-folder.kav) | edges | positive | nothing to sweep |
| [misuse-only-fs-read](misuse-only-fs-read.kav) | misuse | negative | removing needs `Fs` |
| [misuse-error-not-handled](misuse-error-not-handled.kav) | misuse | negative | its error must be handled |
| [fails-a-missing-folder](fails-a-missing-folder.kav) | fails | failure | `NotFound` |
| n/a | attack | | it reads only the app's own folder |
