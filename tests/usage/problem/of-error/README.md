# problem.of_error

`problem.of_error(status: Int, error: Json) -> Problem`, with `require status >= 400 and status <= 599`: a problem made from an error value as JSON. `{"OutOfStock": {"item": "pen"}}` gives code `OutOfStock` and data `{"item": "pen"}`; `"NotFound"` gives code `NotFound`. **For 5xx, the data is dropped**, so a server error never shows hosts, queries or file names. Documented in the [problem README](../../../../packages/problem/README.md), [guide 3](../../../../docs/guide/03-errors.md) and [decision 0003](../../../../docs/decisions/0003-secure-by-default.md). Its `example` clauses are not copied here.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-variant-with-fields](basic-variant-with-fields.kav) | basic | positive | name as code, fields as data |
| n/a | forms | | One way to write it: a function call |
| n/a | layout | | Made by the tool from the other cases |
| [inputs-variant-without-fields](inputs-variant-without-fields.kav) | inputs | positive | a variant without fields: no data |
| [inputs-json-literal](inputs-json-literal.kav) | inputs | positive | the error as a JSON literal |
| [inputs-url-error](inputs-url-error.kav) | inputs | positive | a `url.UrlError` as a 400 |
| n/a | types | | Takes `Json`, gives `Problem` |
| [nest-in-a-response](nest-in-a-response.kav) | nest | positive | inside response |
| [chain-add-instance](chain-add-instance.kav) | chain | positive | the request's id added with `with` |
| n/a | places | | Pure: no capability |
| n/a | mix | | Shown with url in inputs-url-error, with contract in [contract/contract-error](../../contract/contract-error/README.md) |
| [edges-4xx.matrix.toml](edges-4xx.matrix.toml) | edges | positive, matrix (full) | 6 client statuses × 3 error shapes: code and data kept |
| [edges-not-a-variant](edges-not-a-variant.cases.toml) | edges | positive, 5 rows | a number, a list, two keys, `{}`, empty text: the status's code, no data |
| [misuse-not-an-error-status](misuse-not-an-error-status.kav) | misuse | negative | a status below 400 |
| [misuse-arguments-swapped](misuse-arguments-swapped.kav) | misuse | negative | the error and status swapped |
| n/a | fails | | A status worked out while running is shown in [of-status/stages-status-worked-out](../of-status/stages-status-worked-out.kav) |
| [attack-5xx.matrix.toml](attack-5xx.matrix.toml) | attack | positive, matrix (full) | 5 server statuses × 3 error shapes: data always dropped |
| [attack-db-host-hidden](attack-db-host-hidden.kav) | attack | positive | a database host never reaches a 503's body |
| [recipes-status-from-the-error](recipes-status-from-the-error.kav) | recipes | positive | the error type says its status; of_error makes the answer |
| n/a | stages | | The same require as [of-status](../of-status/README.md), shown there |
