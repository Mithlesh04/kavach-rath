# client.retryable

`client.retryable(method: String, status: Int, has_key: Bool) -> Bool`: whether a failed call may be sent again: only when sending it twice does no harm (`GET`, `PUT`, `DELETE`, or a call with an idempotency key) and the failure may pass (no answer at all, status `0`, or 502, 503, 504). Documented in [the client README](../../../../packages/client/README.md), [guide 7](../../../../docs/guide/07-services.md#rules-to-follow-now) and [packages/client/src/lib.kav](../../../../packages/client/src/lib.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-the-contract-examples](basic-the-contract-examples.kav) | basic | positive | the contract's five examples |
| n/a | forms | | one function form |
| n/a | layout | | made by the tool from other cases |
| [inputs-safe-calls-that-may-pass.matrix.toml](inputs-safe-calls-that-may-pass.matrix.toml) | inputs | positive; matrix, full | GET, PUT, DELETE × key × no answer, 502, 503, 504 |
| [inputs-unsafe-calls-with-a-key.matrix.toml](inputs-unsafe-calls-with-a-key.matrix.toml) | inputs | positive; matrix, full | POST, PATCH × key × the statuses that may pass |
| [inputs-answers-that-wont-pass.matrix.toml](inputs-answers-that-wont-pass.matrix.toml) | inputs | positive; matrix, pairwise | every method × key × eleven other statuses |
| n/a | types | | takes `String`, `Int`, `Bool`; gives `Bool` |
| [nest-in-a-retry-loop](nest-in-a-retry-loop.kav) | nest | positive | in a `while` condition |
| n/a | chain | | gives a `Bool`; covered by nest |
| n/a | places | | pure, no capability |
| n/a | edges | | every status that matters is a matrix value |
| [edges-methods-in-capitals](edges-methods-in-capitals.kav) | edges | positive | `get` is not `GET` |
| [misuse-status-as-text](misuse-status-as-text.kav) | misuse | negative | `"503"` |
| n/a | fails | | never fails |
| n/a | attack | | a POST retried without a key is `call/mix-retries-only-what-is-safe` |
| n/a | recipes | | `call` uses it |
| n/a | stages | | no `require` |
