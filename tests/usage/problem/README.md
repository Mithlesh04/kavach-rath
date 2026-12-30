# problem

Usage cases for Rath's `problem` package: error answers in one shape, problem details (RFC 9457), sent as `application/problem+json` ([package README](../../../packages/problem/README.md), [guide 3](../../../docs/guide/03-errors.md)). Pure: no capabilities. It enforces a security rule ([decision 0003](../../../docs/decisions/0003-secure-by-default.md), point 5): a 5xx answer carries a code, never the error's data, so `of_error` and `response` have `attack` cases. Cases count hand-written files plus table rows; a matrix counts once.

| Item | Kind | Cases | About |
|---|---|---|---|
| [field-error](field-error/README.md) | type | 5 | one field of a request that was wrong |
| [problem](problem/README.md) | type | 17 | `Problem`: an error answer; status 400–599 by invariant |
| [title-of](title-of/README.md) | function | 27 | the standard name of every error status |
| [of-status](of-status/README.md) | function | 20 | a problem from a status alone; the require at compile time and while running |
| [of-error](of-error/README.md) | function | 12 | a problem from an error value; 5xx drops the data (two matrices) |
| [invalid](invalid/README.md) | function | 8 | a 422 listing every decoding problem |
| [to-json](to-json/README.md) | function | 7 | the problem as JSON, unset members left out |
| [response](response/README.md) | function | 13 | the problem as an HTTP answer |

## Open questions

Cases left out until the package's README, the guide or a decision answers these:

1. [Guide 3](../../../docs/guide/03-errors.md#what-the-client-gets) shows `data` before `instance` in a problem's JSON; `to_json` writes `instance` before `errors` and `data`, as [guide 2](../../../docs/guide/02-handlers-and-input.md)'s 422 does. Which order is the rule? Cases with both members read them one by one.
2. `of_error` with JSON that is not a variant's form (a number, an object with two keys, a list): is the code the status's title without spaces, and the data dropped? Not documented.
3. `invalid` with a `JsonError` other than `Invalid` (`Syntax`, `TooDeep`, `DuplicateKey`): one `FieldError` with path `""` and the error's printed text? Not documented.
4. A broken invariant of the whole input record: [guide 2](../../../docs/guide/02-handlers-and-input.md#validation-is-the-records-invariants) shows `"path":"qty"`, but Kavach spec 2.12 says such a problem's path is the record's (`""` at the top). Which path does a 422 carry?
5. `title_of` has no `require`: what is the title of a status outside 400–599 (`200`, `302`)?
