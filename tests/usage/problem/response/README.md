# problem.response

`problem.response(p: Problem) -> Response`: the problem as an HTTP answer: its status, `content-type: application/problem+json`, and [`to_json`](../to-json/README.md)'s text as the body. Documented in the [problem README](../../../../packages/problem/README.md) and [guide 3](../../../../docs/guide/03-errors.md#what-the-client-gets). Its `example` clauses (404) are not copied here.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-status-and-type](basic-status-and-type.kav) | basic | positive | status and content type |
| n/a | forms | | One way to write it: a function call |
| n/a | layout | | Made by the tool from the other cases |
| [inputs-with-instance](inputs-with-instance.kav) | inputs | positive | the request's id in the body |
| n/a | types | | Takes `Problem`, gives `std.http.Response` |
| [nest-body-text](nest-body-text.kav) | nest | positive | the body read inside a print |
| [chain-parse-the-body](chain-parse-the-body.kav) | chain | positive | a client parses the body back |
| n/a | places | | Pure: no capability |
| n/a | mix | | Shown with `std.http` in recipes |
| [edges-limits.cases.toml](edges-limits.cases.toml) | edges | positive, 6 rows | at and near the limits 400 and 599 |
| [misuse-status-not-a-problem](misuse-status-not-a-problem.kav) | misuse | negative | a status where a Problem goes |
| n/a | fails | | It can't fail |
| [attack-server-error-answer](attack-server-error-answer.kav) | attack | positive | a 500's body carries the code only |
| [recipes-answer-a-handler-error](recipes-answer-a-handler-error.kav) | recipes | positive | a handler answers a bad body with a 422 problem |
| n/a | stages | | It has no contract to check while compiling |
