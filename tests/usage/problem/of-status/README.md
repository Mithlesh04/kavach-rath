# problem.of_status

`problem.of_status(status: Int, detail: String = "") -> Problem`, with `require status >= 400 and status <= 599`: a problem with only a status: its title, and its title without spaces as its code (`NotFound`). Documented in the [problem README](../../../../packages/problem/README.md) and [src/lib.kav](../../../../packages/problem/src/lib.kav). Its `example` clauses (404, 429) are not copied here.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-forbidden](basic-forbidden.kav) | basic | positive | status, title and code of 403 |
| n/a | forms | | One way to write it: a call with an optional named argument |
| n/a | layout | | Made by the tool from the other cases |
| [inputs-detail](inputs-detail.kav) | inputs | positive | detail passed by name from a variable |
| n/a | types | | Gives `Problem`, no generics |
| [nest-in-a-response](nest-in-a-response.kav) | nest | positive | inside response |
| [chain-with-instance](chain-with-instance.kav) | chain | positive | instance added with `with`, then written as JSON |
| n/a | places | | Pure: no capability |
| n/a | mix | | Shown with url in [of-error/inputs-url-error](../of-error/inputs-url-error.kav) |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 8 rows | the limits 400 and 599, long titles, unnamed statuses |
| [edges-defaults](edges-defaults.kav) | edges | positive | no detail, instance, errors or data |
| [misuse-not-an-error-status.cases.toml](misuse-not-an-error-status.cases.toml) | misuse | negative, 6 rows | a status outside 400–599, one past each limit and others |
| n/a | fails | | Shown in stages: a status worked out while running |
| n/a | attack | | Its input is the program's own status |
| n/a | recipes | | Shown in [response/recipes-answer-a-handler-error](../response/recipes-answer-a-handler-error.kav) |
| [stages-status-worked-out](stages-status-worked-out.kav) | stages | failure | the same require, broken while running, is a panic |
