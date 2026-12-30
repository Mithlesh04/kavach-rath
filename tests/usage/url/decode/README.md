# url.decode

`url.decode(text: String, plus: Bool = false) -> String ! UrlError`: `text` with each `%XX` turned back into its byte; with `plus`, a `+` becomes a space too. A `%` without two hexadecimal digits is `BadEscape(at:)`, bytes that aren't UTF-8 are `NotText`, an escaped byte 0 is `NulByte`. Documented in the [url README](../../../../packages/url/README.md) and [src/lib.kav](../../../../packages/url/src/lib.kav). Its `example` clauses (`caf%C3%A9`, `a+b`, `100%`, `%00`) are not copied here.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-percent-escapes](basic-percent-escapes.kav) | basic | positive | decode turns each %XX escape back into its character |
| n/a | forms | | One way to write it: a function call with an optional named argument, shown in inputs |
| n/a | layout | | Made by the tool from the other cases |
| [inputs-plus-for-forms](inputs-plus-for-forms.kav) | inputs | positive | plus passed from a parameter, true and false |
| [inputs-lowercase-hex](inputs-lowercase-hex.kav) | inputs | positive | lowercase hexadecimal digits decode the same |
| n/a | types | | Takes and gives fixed types, no generics |
| [nest-in-a-map](nest-in-a-map.kav) | nest | positive | decode inside map's lambda, with a stand-in on failure |
| [chain-then-split](chain-then-split.kav) | chain | positive | the decoded text is split |
| n/a | places | | Pure: no capability, so no place changes what it does |
| n/a | mix | | Shown with problem in [problem/of-error](../../problem/of-error/README.md) |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 11 rows | empty, one escape, decoded once, plus, emoji, Japanese |
| [misuse-missing-try](misuse-missing-try.kav) | misuse | negative | a result that can fail used without try |
| [misuse-plus-as-text](misuse-plus-as-text.kav) | misuse | negative | plus given text instead of a Bool |
| [fails.cases.toml](fails.cases.toml) | fails | failure, 7 rows | bad escapes with their place, bytes that aren't UTF-8 |
| [attack.cases.toml](attack.cases.toml) | attack | failure, 6 rows | escaped byte 0, overlong UTF-8, surrogates: refused, not repaired |
| [attack-a-raw-byte-0](attack-a-raw-byte-0.kav) | attack | positive | a byte 0 not written as `%00` is refused too |
| [recipes-file-name-from-a-link](recipes-file-name-from-a-link.kav) | recipes | positive | the file name at the end of a download link |
| n/a | stages | | No compile-time check: a literal argument runs as a worked-out one |
