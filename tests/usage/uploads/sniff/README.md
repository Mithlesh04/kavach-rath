# uploads.sniff

`sniff(head: Bytes) -> Kind?`: the kind of a file whose first bytes are `head`: PNG, JPEG, GIF, WebP or PDF, or `none`. A file's kind comes from its first bytes, never from its name or its `content-type`, so an SVG or an HTML page carrying a script is never taken for an image ([package README](../../../../packages/uploads/README.md), [src/lib.kav](../../../../packages/uploads/src/lib.kav)).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-png](basic-a-png.kav) | basic | positive | a PNG |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 4 rows | text as bytes, a literal, a variable, a slice |
| [inputs-a-file-read-from-disk](inputs-a-file-read-from-disk.kav) | inputs | positive | a PDF named `photo.png` |
| [chain-kind-then-extension](chain-kind-then-extension.kav) | chain | positive | fed to `extension` |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 14 rows | every kind, shortest marks, one byte short, near misses |
| [misuse-text-for-bytes](misuse-text-for-bytes.kav) | misuse | negative | text where bytes go |
| n/a | fails | | pure; `none` is its refusal |
| [attack.cases.toml](attack.cases.toml) | attack | positive, 8 rows | scripts and programs are no kind |
