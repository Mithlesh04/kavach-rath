# rath.logs.HandlerFailed

`logs.HandlerFailed { route, request_id, trace_id, error }` is the log event of a handler's server error (5xx): the error in full for the people running the service, while the client gets only its code and request id. `logs.failed` logs it at `error`. Documented in [logs.kav](../../../../packages/rath/src/logs.kav) and [design/security-model.md](../../../../docs/design/security-model.md#logs).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-made-and-printed](basic-made-and-printed.kav) | basic | positive | Made and printed |
| [forms-logged-with-log-error](forms-logged-with-log-error.kav) | forms | positive | Logged by a program with `log.error` |
| n/a | layout | | Made by the tool from other cases |
| [edges-empty-texts](edges-empty-texts.kav) | edges | positive | Empty texts |
| [misuse-a-secret-error](misuse-a-secret-error.kav) | misuse | negative | A secret in `error` |
| [misuse-error-left-out](misuse-error-left-out.kav) | misuse | negative | `error` left out |
| n/a | attack | | A plain record; its secret rule is a misuse case |
