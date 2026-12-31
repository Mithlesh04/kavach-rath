# problem.to_json

`problem.to_json(p: Problem) -> Json`: the problem as JSON, with the members RFC 9457 names (`type` is `about:blank`, `title`, `status`) and Rath's `code`, then `detail`, `instance`, `errors` and `data` when they are set. Documented in the [problem README](../../../../packages/problem/README.md), [guide 2](../../../../docs/guide/02-handlers-and-input.md) and [guide 3](../../../../docs/guide/03-errors.md#what-the-client-gets). Its `example` clauses are not copied here.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-status-only](basic-status-only.kav) | basic | positive | a problem with only a status |
| n/a | forms | | One way to write it: a function call |
| n/a | layout | | Made by the tool from the other cases |
| [inputs-every-member](inputs-every-member.kav) | inputs | positive | detail, instance and errors written |
| n/a | types | | Takes `Problem`, gives `Json` |
| [nest-read-a-member](nest-read-a-member.kav) | nest | positive | one member read |
| [chain-then-stringify](chain-then-stringify.kav) | chain | positive | turned into text |
| n/a | places | | Pure: no capability |
| n/a | mix | | Shown with Kavach's JSON in nest and chain |
| [edges-unset-members-left-out](edges-unset-members-left-out.kav) | edges | positive | unset members are not written |
| [edges-member-order](edges-member-order.kav) | edges | positive | every member set, in their order |
| [misuse-method-form](misuse-method-form.kav) | misuse | negative | called as a method |
| n/a | fails | | It can't fail |
| [attack-a-server-error-keeps-its-data-inside](attack-a-server-error-keeps-its-data-inside.kav) | attack | positive | a 5xx made by hand is written without its `data` |
| n/a | recipes | | Shown in [of-error/recipes-status-from-the-error](../of-error/recipes-status-from-the-error.kav) |
| n/a | stages | | It has no contract to check while compiling |
