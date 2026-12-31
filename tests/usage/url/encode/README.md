# url.encode

`url.encode(text: String) -> String`: `text` with every byte but the unreserved ones (RFC 3986: `A–Z a–z 0–9 - . _ ~`) written as `%XX`, safe in a path piece or a query value. Documented in the [url README](../../../../packages/url/README.md) and [src/lib.kav](../../../../packages/url/src/lib.kav). Its `ensure` clause (decoding gives the text back) and `example` clauses are not copied here.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-space-and-ampersand](basic-space-and-ampersand.kav) | basic | positive | spaces and & written as %XX |
| n/a | forms | | One way to write it: a function call |
| n/a | layout | | Made by the tool from the other cases |
| [inputs-parameter](inputs-parameter.kav) | inputs | positive | search words from a parameter |
| n/a | types | | Takes and gives `String`, no generics |
| [nest-in-a-template](nest-in-a-template.kav) | nest | positive | inside a template that builds a link |
| [chain-then-len](chain-then-len.kav) | chain | positive | one two-byte character is six characters of escapes |
| n/a | places | | Pure: no capability, so no place changes what it does |
| n/a | mix | | Shown with contract in [contract/parts](../../contract/parts/README.md) |
| [edges.matrix.toml](edges.matrix.toml) | edges | positive, matrix (full) | 17 kinds of character × 4 places in the text |
| [misuse-number](misuse-number.kav) | misuse | negative | a number passed where text goes |
| [misuse-try-on-encode](misuse-try-on-encode.kav) | misuse | warning | try on a call that can't fail: a warning |
| n/a | fails | | It can't fail |
| [attack-query-injection](attack-query-injection.kav) | attack | positive | & and = can't add a query pair; ../ can't add a segment |
| [attack-nul-byte](attack-nul-byte.kav) | attack | positive | a byte 0 is written %00 |
| [recipes-build-a-query-string](recipes-build-a-query-string.kav) | recipes | positive | a query string from names and values |
| n/a | stages | | No compile-time check: a literal argument runs as a worked-out one |
