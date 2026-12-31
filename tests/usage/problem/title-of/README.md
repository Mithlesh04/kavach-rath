# problem.title_of

`problem.title_of(status: Int) -> String`: the standard name of an error status (RFC 9110); another 4xx is `Client Error`, another 5xx `Server Error`; a status outside 400–599 breaks its `require`. Documented in the [problem README](../../../../packages/problem/README.md) and [src/lib.kav](../../../../packages/problem/src/lib.kav). Its `example` clauses (404, 499, 599) are not copied here.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-conflict](basic-conflict.kav) | basic | positive | 409 is Conflict |
| n/a | forms | | One way to write it: a function call |
| n/a | layout | | Made by the tool from the other cases |
| [inputs-from-a-variable](inputs-from-a-variable.kav) | inputs | positive | statuses from a loop variable |
| n/a | types | | Takes `Int`, gives `String` |
| [nest-in-a-template](nest-in-a-template.kav) | nest | positive | inside a status line |
| [chain-then-code](chain-then-code.kav) | chain | positive | the title without spaces is the code |
| n/a | places | | Pure: no capability |
| n/a | mix | | Shown in [of-status](../of-status/README.md) |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 22 rows | every named status, and unnamed 4xx and 5xx |
| [misuse-status-as-text](misuse-status-as-text.kav) | misuse | negative | the status as text |
| [misuse-not-an-error-status](misuse-not-an-error-status.cases.toml) | misuse | negative, 4 rows | 200, 302, 399, 600: the `require` at compile time |
| n/a | fails | | It can't fail |
| n/a | attack | | It reads no outside input |
| n/a | recipes | | Shown in [response/recipes-answer-a-handler-error](../response/recipes-answer-a-handler-error.kav) |
| n/a | stages | | It has no contract to check while compiling |
