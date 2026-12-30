# rath.logs.failed

`logs.failed(route, request_id, trace_id, error)` logs a handler's server error (5xx) as a `HandlerFailed` event at `error`, for the people running the service, while the client gets only the code and the request id. A `secret` field in the error prints as `<secret>`, and a secret can't be passed as the text at all. Documented in [logs.kav](../../../../packages/rath/src/logs.kav) and [design/security-model.md](../../../../docs/design/security-model.md#logs). The base project turns the console log off, so each case that checks log lines gives its own `kavach.toml` with `console = true`.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-server-error](basic-a-server-error.kav) | basic | positive | One `ERROR` line |
| n/a | forms | | A function: one way to call it |
| n/a | layout | | Made by the tool from other cases |
| [inputs-from-a-context](inputs-from-a-context.kav) | inputs | positive | The id from `rath.context`, the error from a value |
| n/a | types | | Takes text only |
| [nest-in-a-catch](nest-in-a-catch.kav) | nest | positive | Inside a `catch` |
| n/a | chain | | It gives no value |
| n/a | places | | Uses no capability |
| [edges-empty-texts](edges-empty-texts.kav) | edges | positive | Empty texts |
| [edges-a-line-break-in-the-error](edges-a-line-break-in-the-error.kav) | edges | positive | A line break stays quoted |
| [misuse-a-secret-in-the-error](misuse-a-secret-in-the-error.kav) | misuse | negative | A secret in the text |
| [misuse-an-error-value-not-text](misuse-an-error-value-not-text.kav) | misuse | negative | An error value instead of its text |
| n/a | fails | | It never fails |
| n/a | attack | | No hostile input reaches it: its secret rule is the misuse case |
