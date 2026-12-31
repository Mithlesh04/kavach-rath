# rath.App.handle

`app.handle(request) -> Response` gives a ready app's answer to one request, with no server and no port: the request id, a CORS preflight, routing, sign-in, roles, limits, the deadline, the input, the handler and the headers, in the order of [design/architecture.md](../../../../docs/design/architecture.md#the-path-of-a-request). It never fails: every refusal is an answer with its status, as a problem. Tests call it after `ready` ([guide 8](../../../../docs/guide/08-testing.md#testing-the-whole-app)); `run` calls it for each request. What it answers by itself is in [guide 3](../../../../docs/guide/03-errors.md#errors-rath-answers-itself) and [guide 2](../../../../docs/guide/02-handlers-and-input.md#where-input-comes-from).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-answer-one-request](basic-answer-one-request.kav) | basic | positive | One GET answered with 200, JSON and the result |
| [edges-allow-in-the-order-added](edges-allow-in-the-order-added.kav) | edges | positive | `allow` lists methods in the order added |
| n/a | forms | | a method with one form |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 6 rows | The request made by `rath.request`, as a `Request` record, changed with `with`, with a charset, over lines |
| [chain-body-to-json](chain-body-to-json.kav) | chain | positive | The body parsed to read a problem's `code` and `data` |
| [edges-body-agrees-with-path](edges-body-agrees-with-path.kav) | edges | positive | A body repeating a path field with the same value is fine |
| [edges-head-as-get](edges-head-as-get.kav) | edges | positive | HEAD answered as GET, the same body |
| [edges-deadline.cases.toml](edges-deadline.cases.toml) | edges | positive, 4 rows | `x-timeout-ms` spent, left, past the five-minute cap, not a number |
| [misuse-path-for-a-request](misuse-path-for-a-request.kav) | misuse | negative | A path where a `Request` goes |
| [misuse-try-on-an-answer](misuse-try-on-an-answer.kav) | misuse | warning | `try` on `handle`, which never fails: a warning |
| [fails-rath-answers.cases.toml](fails-rath-answers.cases.toml) | fails | failure, 14 rows | 404, 405 with `allow`, 400, 401 with `www-authenticate`, 403, 422, 504, before the handler |
| [fails-body-not-sent-as-json](fails-body-not-sent-as-json.kav) | fails | failure | A form body: 415 |
| [attack-path-tricks-raw.cases.toml](attack-path-tricks-raw.cases.toml) | attack | failure, 6 rows | Path tricks refused with 400 before a raw rest route |
| [attack-refused-bodies.matrix.toml](attack-refused-bodies.matrix.toml) | attack | failure, matrix | Unknown, missing and wrong-typed fields and an empty body, by method and sign-in: 422 |
| [attack-not-json-body.cases.toml](attack-not-json-body.cases.toml) | attack | failure, 1 row | A form-encoded body sent as JSON: 400 |
| [attack-body-contradicts-path](attack-body-contradicts-path.kav) | attack | failure | `{"id": 9}` sent to `/orders/7`: 422 |
| [attack-preflight-from-another-site](attack-preflight-from-another-site.kav) | attack | failure | A preflight from an origin the policy doesn't name: 403 |
| [recipes-test-the-whole-app](recipes-test-the-whole-app.kav) | recipes | positive | A `test` of the whole app, as guide 8 writes it |
| [../mix-every-method.matrix.toml](../mix-every-method.matrix.toml) | mix | matrix | Every route method, by how the request is signed in |
| n/a | places | | no capability; called in tests, jobs and by `run` |
| n/a | stages | | no `require`; every answer is worked out while running |
