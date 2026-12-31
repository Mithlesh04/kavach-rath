# rath.context

`rath.context<S>(state: S, user: User, request_id: String = "test-request") -> Ctx<S>` makes a context for calling a handler directly, as tests and background jobs do: no server and no request on the wire. A handler called this way is a plain function: its error comes back to the caller. Documented in [guide 8](../../../../docs/guide/08-testing.md#handlers-are-functions-call-them) and the [rath README](../../../../packages/rath/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-call-a-handler](basic-call-a-handler.kav) | basic | positive | A handler called with a state and a user |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 7 rows | A number, text or list state; a request id; named arguments; nobody; a user from a call |
| [chain-user-has-a-role](chain-user-has-a-role.kav) | chain | positive | Its user's role checked in one chain |
| [places-in-a-test](places-in-a-test.kav) | places | positive | In a `test` block: another user's order is not found |
| [places-in-a-task](places-in-a-task.kav) | places | positive | In a spawned task, for a background job |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 5 rows | Request ids empty, one character, with spaces, Unicode, 65 characters: kept as given |
| [fails-handler-error-caught](fails-handler-error-caught.kav) | fails | failure | The handler's `NotFound` comes back to the caller |
| [misuse-without-a-user](misuse-without-a-user.kav) | misuse | negative | No user |
| [misuse-user-id-as-text](misuse-user-id-as-text.kav) | misuse | negative | The id where a `User` goes |
| [edges-the-request-inside](edges-the-request-inside.kav) | edges | positive | `GET /` with no headers |
| n/a | attack | | It is for tests and jobs; nothing from outside reaches it |
