# files.serve

`serve(r: Request, root: String, path: String, cache: String = "public, max-age=300", index: String = "index.html", policy: String = "") -> Response uses Fs.read`: answers `r` with the file below `root` that `path` names, streamed. 404 when the path isn't safe or nothing is there (a folder gives its `index` file; a link anywhere along the path gives 404); 304 when the client's `if-none-match` names it. Every answer says `nosniff`; HTML pages get [`page_policy`](../page-policy/README.md) (or `policy`), other files a policy that runs nothing ([package README](../../../../packages/files/README.md), [src/lib.kav](../../../../packages/files/src/lib.kav)).

Every case that runs gives its files with `File:` (or the table's `files`), reads them from its own project folder, and says `Needs: files`. Cases print the headers the docs fix; the tag's time part and the content type's charset are never printed whole.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-stylesheet](basic-a-stylesheet.kav) | basic | positive | type, length, tag, cache, policy, `nosniff` |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 5 rows | defaults, `cache`, `index`, `policy`, variables |
| n/a | nest, chain | | it gives a `Response`, read in place (`.status`, `.header`) in every case |
| [places-a-plain-handler](places-a-plain-handler.kav) | places | positive | inside a `std.http` handler |
| [places-a-task](places-a-task.kav) | places | positive | inside `spawn` |
| [places-a-test-on-a-fake-disk](places-a-test-on-a-fake-disk.kav) | places | positive | inside a `test` with `Fs = fake` |
| [mix-methods-and-kinds.matrix.toml](mix-methods-and-kinds.matrix.toml) | mix | positive, matrix (pairwise) | in a Rath raw route: file kinds × methods |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 9 rows | index pages, `.htm`, deep, empty, missing |
| [edges-if-none-match.cases.toml](edges-if-none-match.cases.toml) | edges | positive, 4 rows | the tag, `*`, a list, another tag |
| [edges-not-modified-has-no-body](edges-not-modified-has-no-body.kav) | edges | positive | 304 without a body |
| [misuse-pub-fn-without-fs-read](misuse-pub-fn-without-fs-read.kav) | misuse | negative | a `pub fn` must list `Fs.read` |
| [misuse-root-and-path-swapped](misuse-root-and-path-swapped.kav) | misuse | negative | arguments out of order |
| n/a | fails | | it never fails: whatever can't be served is a 404 |
| [attack.cases.toml](attack.cases.toml) | attack | positive, 15 rows | climbing, hidden, devices, streams, drives: 404 with files there to find |
| [attack-path-tricks-through-an-app.cases.toml](attack-path-tricks-through-an-app.cases.toml) | attack | positive, 6 rows | [values.toml](../../values.toml) path attacks: 400 from the router |
| [attack-double-encoded-through-an-app](attack-double-encoded-through-an-app.kav) | attack | positive | decoded once, found nowhere: 404 |
| [attack-an-svg-runs-nothing](attack-an-svg-runs-nothing.kav) | attack | positive | a script in an SVG stays dead |
| [attack-links-are-never-followed](attack-links-are-never-followed.kav) | attack | positive | links to a file and a folder above (Linux, macOS) |
| [recipes-a-storefront](recipes-a-storefront.kav) | recipes | positive | `/` and `/assets/*path`, as the shop example |
