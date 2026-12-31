# client.build

`client.build(method: String, pattern: String, input: Json, authority: String, token: String, request_id: String) -> Built ! ContractError`: the HTTP/2 request for `input` on `method` and `pattern` to `authority`, without sending it: named pieces go into the path, percent-encoded; for `GET` and `DELETE` the rest goes into the query, for the others into a JSON body with `content-type: application/json`. `token`, when not empty, is sent as the bearer token; `request_id` as `x-request-id`. Pure. Documented in [the client README](../../../../packages/client/README.md), [the contract README](../../../../packages/contract/README.md) and [examples/03-services](../../../../examples/03-services/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-post-with-a-token](basic-a-post-with-a-token.kav) | basic | positive | every header of a POST |
| n/a | forms | | one function form |
| n/a | layout | | made by the tool from other cases |
| [inputs-methods-token-and-id.matrix.toml](inputs-methods-token-and-id.matrix.toml) | inputs | positive; matrix, full | five methods × a token or none |
| [inputs-path-and-query.cases.toml](inputs-path-and-query.cases.toml) | inputs | positive, 5 rows | a piece, an encoded piece, a query, a DELETE, a POST |
| n/a | types | | takes `String`s and `Json`, gives `Built` |
| n/a | nest | | covered by chain |
| [chain-header-names](chain-header-names.kav) | chain | positive | `.headers.filter(…).len()` |
| n/a | places | | pure, no capability |
| n/a | edges | | a GET without a body: `built/edges-a-get-has-no-body`; no token: a matrix value |
| [edges-no-request-id](edges-no-request-id.kav) | edges | positive | an empty request id sends no header |
| [misuse-a-record-for-the-input](misuse-a-record-for-the-input.kav) | misuse | negative | a record, not `Json` |
| [misuse-without-try](misuse-without-try.kav) | misuse | negative | the error left unhandled |
| [fails-inputs-that-cant-be-sent.cases.toml](fails-inputs-that-cant-be-sent.cases.toml) | fails | failure, 2 rows | a path piece missing |
| [attack-a-piece-that-climbs](attack-a-piece-that-climbs.kav) | attack | positive | `../` in an id stays in its piece |
| [recipes-a-call-without-a-network](recipes-a-call-without-a-network.kav) | recipes | positive | built, sent through `app.handle`, answered |
| n/a | stages | | no `require` |
