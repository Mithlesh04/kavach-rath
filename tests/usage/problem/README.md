# problem

Usage cases for Rath's `problem` package: error answers in one shape, problem details (RFC 9457), sent as `application/problem+json` ([package README](../../../packages/problem/README.md), [guide 3](../../../docs/guide/03-errors.md)). Pure: no capabilities. It enforces a security rule ([decision 0003](../../../docs/decisions/0003-secure-by-default.md), point 5): a 5xx answer carries a code, never the error's data, so `of_error` and `response` have `attack` cases. Cases count hand-written files plus table rows; a matrix counts once.

| Item | Kind | Cases | About |
|---|---|---|---|
| [field-error](field-error/README.md) | type | 5 | one field of a request that was wrong |
| [problem](problem/README.md) | type | 17 | `Problem`: an error answer; status 400–599 by invariant |
| [title-of](title-of/README.md) | function | 31 | the standard name of every error status |
| [of-status](of-status/README.md) | function | 20 | a problem from a status alone; the require at compile time and while running |
| [of-error](of-error/README.md) | function | 17 | a problem from an error value; 5xx drops the data (two matrices) |
| [invalid](invalid/README.md) | function | 12 | a 422 listing every decoding problem |
| [to-json](to-json/README.md) | function | 8 | the problem as JSON, unset members left out |
| [response](response/README.md) | function | 13 | the problem as an HTTP answer |

## Open questions

Answered 2027-01-01 in the [package README](../../../packages/problem/README.md#details): the members' order is fixed ([to-json/edges-member-order](to-json/edges-member-order.kav); guide 3 now shows it), JSON that isn't a variant gives the status's code and no data ([of-error/edges-not-a-variant](of-error/edges-not-a-variant.cases.toml)), another `JsonError` is one problem at path `""` ([invalid/edges-other-errors](invalid/edges-other-errors.cases.toml)), an invariant's path is `""` (guide 2 corrected; [rath/app-post/edges-an-invariant-has-no-field-path](../rath/app-post/edges-an-invariant-has-no-field-path.kav)), and `title_of` now requires 400–599 ([title-of/misuse-not-an-error-status](title-of/misuse-not-an-error-status.cases.toml)). None are left.
