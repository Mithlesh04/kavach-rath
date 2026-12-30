# problem.Problem

`problem.Problem { status: Int, title: String, code: String, detail: String = "", instance: String = "", errors: [FieldError] = [], data: Json = none }`, with `invariant status >= 400 and status <= 599`: an error answer. `code` is the error's name for programs, `detail` a sentence for people, `instance` the request's id. Documented in the [problem README](../../../../packages/problem/README.md), [src/lib.kav](../../../../packages/problem/src/lib.kav) and [guide 3](../../../../docs/guide/03-errors.md#what-the-client-gets).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-literal](basic-literal.kav) | basic | positive | status, title and code |
| [forms-defaults](forms-defaults.kav) | forms | positive | made with only the fields without defaults |
| [forms-every-field](forms-every-field.kav) | forms | positive | every field by name |
| [forms-with](forms-with.kav) | forms | positive | a changed copy made with `with` |
| [forms-from-functions](forms-from-functions.kav) | forms | positive | of_status, of_error and invalid all give one |
| n/a | layout | | Made by the tool from the other cases |
| n/a | inputs | | A record: its fields are shown in forms |
| n/a | types | | No generics; `data` is `Json` |
| n/a | nest | | Shown in [of-status/nest-in-a-response](../of-status/nest-in-a-response.kav) |
| n/a | chain | | Shown in [of-status/chain-with-instance](../of-status/chain-with-instance.kav) |
| n/a | places | | Pure: no capability |
| n/a | mix | | Shown in [of-error/inputs-url-error](../of-error/inputs-url-error.kav) |
| [edges-limits.cases.toml](edges-limits.cases.toml) | edges | positive, 4 rows | the statuses 400 and 599, and one inside each |
| [edges-past-limit.cases.toml](edges-past-limit.cases.toml) | edges | failure, 4 rows | one past each limit, and success statuses: a panic |
| [edges-status-changed-later](edges-status-changed-later.kav) | edges | failure | a status changed past the limit later: a panic |
| [misuse-missing-code](misuse-missing-code.kav) | misuse | negative | code left out |
| [misuse-status-as-text](misuse-status-as-text.kav) | misuse | negative | the status as text |
| [fails-status-from-outside](fails-status-from-outside.kav) | fails | failure | made with catch, a broken invariant is an error to handle |
| n/a | attack | | The 5xx rule is [of-error](../of-error/README.md)'s |
| n/a | recipes | | Shown in [of-error/recipes-status-from-the-error](../of-error/recipes-status-from-the-error.kav) |
| n/a | stages | | Its invariant is checked when the program runs, for literals too (Kavach 7.7 covers require and ensure only) |
