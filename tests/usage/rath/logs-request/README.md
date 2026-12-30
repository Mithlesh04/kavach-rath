# rath.logs.request

`logs.request(method, route, status, ms, request_id, trace_id, user)` logs an answered request as a `RequestDone` event: server errors (5xx) as `error`, others as `info`, one line each (`INFO RequestDone(…)`). It also adds the request to the `http.server.request.duration` histogram sent with `[log.otlp]`. `App.handle` calls it with the route's **pattern**, never the path or query. Levels are the program owner's, in `kavach.toml` (`[log.levels] RequestDone = "warn"`). Documented in [logs.kav](../../../../packages/rath/src/logs.kav), [design/security-model.md](../../../../docs/design/security-model.md#logs) and Kavach's [std.log](https://github.com/Mithlesh04/kavach/blob/main/docs/spec/14-standard-library/12-log.md). The base project turns the console log off, so each case that checks log lines gives its own `kavach.toml` with `console = true`.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-an-answered-request](basic-an-answered-request.kav) | basic | positive | One `INFO` line |
| n/a | forms | | A function: one way to call it |
| n/a | layout | | Made by the tool from other cases |
| [inputs-levels.cases.toml](inputs-levels.cases.toml) | inputs | positive, 8 rows | 200 to 499 as `INFO`, 500 to 599 as `ERROR`: at the edge |
| n/a | types | | Takes text and numbers only |
| [nest-in-a-loop](nest-in-a-loop.kav) | nest | positive | Called in a loop, in order |
| n/a | chain | | It gives no value |
| n/a | places | | Uses no capability |
| [edges-level-from-settings](edges-level-from-settings.kav) | edges | positive | `RequestDone = "warn"` leaves out the `INFO` line |
| [misuse-status-as-text](misuse-status-as-text.kav) | misuse | negative | Text for the status |
| [misuse-a-token-as-the-user](misuse-a-token-as-the-user.kav) | misuse | negative | A secret can't reach the log |
| [misuse-it-gives-no-value](misuse-it-gives-no-value.kav) | misuse | negative | Its result kept |
| n/a | fails | | It never fails |
| n/a | attack | | "Logged by pattern, never path" happens in `App.handle`, whose log line holds a time and a request id a case can't fix; see the open question |
