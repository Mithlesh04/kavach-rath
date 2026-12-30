# rath.logs.RequestDone

`logs.RequestDone { method, route, status, ms, request_id, trace_id, user }` is the log event of an answered request: the route **pattern** (`/orders/:id`), never its path or query. It implements `LogEvent`, so it is written as one line, `INFO RequestDone(…)`. `logs.request` makes and logs it; levels are set in `kavach.toml` (`[log.levels] RequestDone = "warn"`). Documented in [logs.kav](../../../../packages/rath/src/logs.kav) and [design/security-model.md](../../../../docs/design/security-model.md#logs).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-made-and-printed](basic-made-and-printed.kav) | basic | positive | Made and printed |
| [forms-logged-by-an-app](forms-logged-by-an-app.kav) | forms | positive | Logged by a program with `log.warn` |
| [forms-read-field-by-field](forms-read-field-by-field.kav) | forms | positive | Fields read; a copy made with `with` |
| n/a | layout | | Made by the tool from other cases |
| [edges-empty-and-zero](edges-empty-and-zero.kav) | edges | positive | Empty texts and zeros |
| [misuse-a-field-left-out](misuse-a-field-left-out.kav) | misuse | negative | Fields left out |
| [misuse-the-path-field](misuse-the-path-field.kav) | misuse | negative | No `path` field |
| n/a | attack | | A plain record; see [logs-request](../logs-request/README.md) |
