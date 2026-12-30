# config.parse.shown

`shown(value: String) -> String`: at most 40 characters of `value`, in quotes, for a problem's text; a longer value is cut to 40 and ends with `…`. Its examples are the contract: `shown("80a")` is `"80a"`, and a 50-character value gives 43 characters. Documented in [parse.kav](../../../../packages/config/src/parse.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-in-quotes](basic-in-quotes.kav) | basic | positive | `80a` is shown as `"80a"` |
| n/a | forms | | one way to write it: a function with one argument |
| [inputs-a-value-from-a-reader](inputs-a-value-from-a-reader.kav) | inputs | positive | a value read with `text` |
| [nest-in-a-message](nest-in-a-message.kav) | nest | positive | inside a problem's text, as the parsers use it |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 5 rows | empty, 39, 40 and 41 characters, and 50 |
| [misuse-a-number](misuse-a-number.kav) | misuse | negative | it shows text |
| [attack-a-very-long-value](attack-a-very-long-value.kav) | attack | positive | a megabyte of text is shown in 43 characters |
| [attack-a-line-break](attack-a-line-break.kav) | attack | positive | a line break is shown as `\n`, on one line |
