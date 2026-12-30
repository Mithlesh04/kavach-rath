# uploads.Rules

`Rules { max_bytes: Int = 10_000_000, max_files: Int = 10, max_fields: Int = 50, max_field_bytes: Int = 65_536, kinds: [Kind] = [Png, Jpeg, Gif, Webp] }`: what a form may hold. `max_bytes` counts every file and plain field together. Its invariants: `max_bytes` from 1 to 1,000,000,000; `max_files` from 1 to 100 (each file keeps a file open until the form is read); `max_fields` from 0 to 1,000; `max_field_bytes` from 1 to 1,000,000 ([package README](../../../../packages/uploads/README.md), [src/lib.kav](../../../../packages/uploads/src/lib.kav)).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-the-defaults](basic-the-defaults.kav) | basic | positive | every default |
| [forms.cases.toml](forms.cases.toml) | forms | positive, 6 rows | defaults, some fields named, imported, `with`, every field |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 9 rows | each limit at its smallest and largest |
| [edges-past.cases.toml](edges-past.cases.toml) | edges | failure, 8 rows | each limit one past: the invariant panics |
| [misuse-an-unknown-rule](misuse-an-unknown-rule.kav) | misuse | negative | `max_size` is not a field |
| [misuse-size-as-text](misuse-size-as-text.kav) | misuse | negative | `"2MB"` |
| n/a | attack | | the rules are enforced by [save](../save/README.md), whose cases hold forms at, under and past each |
