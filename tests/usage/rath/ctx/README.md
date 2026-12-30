# rath.Ctx

`type Ctx<S>` is what a handler gets beside its input: `state` (the app's shared state, of type `S`), `user` (who is asking), `request_id` (for logs and support) and `request` (the request itself). Rath makes one for each request; `rath.context(state, user)` makes one for calling a handler directly. Its methods are [`set_header`](../ctx-set-header/README.md), [`time_left_ms`](../ctx-time-left-ms/README.md), [`dev_errors`](../ctx-dev-errors/README.md) and [`added_headers`](../ctx-added-headers/README.md). Documented in [guide 2](../../../../docs/guide/02-handlers-and-input.md), [guide 8](../../../../docs/guide/08-testing.md), [design/architecture](../../../../docs/design/architecture.md#shared-state) and the [rath README](../../../../packages/rath/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-read-state-and-user](basic-read-state-and-user.kav) | basic | positive | A handler reads `ctx.state` and `ctx.user` |
| [forms-made-by-context](forms-made-by-context.kav) | forms | positive | `rath.context` with the default and a given request id |
| [forms-made-by-the-pipeline](forms-made-by-the-pipeline.kav) | forms | positive | Rath's own: the request as sent, the id the answer carries |
| [edges-request-id.cases.toml](edges-request-id.cases.toml) | edges | positive, 8 rows | A caller's `x-request-id` at 8 and 64 characters kept; 7, 65 and unsafe ones replaced |
| [edges-state-shared-across-requests](edges-state-shared-across-requests.kav) | edges | positive | A `Shared` counter in the state, reached by every request |
| [misuse-state-field-it-lacks](misuse-state-field-it-lacks.kav) | misuse | negative | `ctx.state.name` on `Ctx<NoState>` |
| [misuse-private-deadline](misuse-private-deadline.kav) | misuse | negative | Reading the private deadline field |
| n/a | fails | | A Ctx can't fail to be made |
| n/a | attack | | Request ids that could forge log lines are refused: [edges-request-id](edges-request-id.cases.toml) shows them replaced |
