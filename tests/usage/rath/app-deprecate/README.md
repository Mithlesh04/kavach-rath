# rath.App.deprecate

`app.deprecate(route, since_ms, sunset_ms: 0, link: "") -> App<S>` marks a route added before as going ([guide 4](../../../../docs/guide/04-api-docs.md#retire-a-route)): `deprecation`, `sunset` and `link` headers, `deprecated` in OpenAPI, a `RetiredCalled` log event per call.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-headers](basic-headers.kav) | basic | positive | The headers on the old route only |
| [misuse-sunset-before-since](misuse-sunset-before-since.kav) | misuse | negative | A sunset before the deprecation breaks the contract |
| n/a | fails | | a route the app doesn't have: `StartError.NoSuchRoute`, tested in `packages/rath/src/setup.test.kav` |
| n/a | places | | no capability; called where the app is built |
