# rath.request

`rath.request(method: String, path: String, body: String = "", token: String = "", headers: [Header] = []) -> Request` makes a request for testing a ready app with `app.handle`: `body` is sent as JSON (`content-type: application/json`), `token` as `authorization: Bearer <token>`, then `headers`. With no body and no token it has no headers. Contract examples in [src/lib.kav](../../../../packages/rath/src/lib.kav); documented in [guide 8](../../../../docs/guide/08-testing.md#testing-the-whole-app) and the [rath README](../../../../packages/rath/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-get](basic-get.kav) | basic | positive | A GET with no body and no headers |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 8 rows | Token, body, both in either order, a template body, own headers, every argument named |
| [inputs-body-and-headers-kept](inputs-body-and-headers-kept.kav) | inputs | positive | The body's bytes and the extra headers kept |
| [nest-in-handle](nest-in-handle.kav) | nest | positive | Inside `app.handle`: 401 without a token, 200 with one |
| [chain-header-of-token](chain-header-of-token.kav) | chain | positive | Passed to `rath.bearer` |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 7 rows | The root, path tricks, HEAD, OPTIONS, a made-up method, Unicode: kept as given (refusing them is `handle`'s job) |
| [edges-a-query-in-its-own-field](edges-a-query-in-its-own-field.kav) | edges | positive | What follows `?` is in `query`, not in `path` |
| [misuse-record-as-body](misuse-record-as-body.kav) | misuse | negative | A record where the body's text goes |
| [misuse-without-a-path](misuse-without-a-path.kav) | misuse | negative | No path |
| [edges-its-own-content-type](edges-its-own-content-type.kav) | edges | positive | its own `content-type` is the only one |
| n/a | fails | | It builds a value and can't fail |
| n/a | attack | | It makes requests; what Rath refuses is in [app-handle](../app-handle/README.md) |
