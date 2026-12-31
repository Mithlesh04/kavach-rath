# rath.App.raw

`app.raw(method, pattern, handler, access: Access.SignedIn, roles: [], callers: []) -> App<S>` adds a route answered by a function of the raw request: `fn(Request, {String: String}, Ctx<S>) -> Response`, which gets the path's named pieces. It is for files, uploads, WebSockets and event streams; Rath still refuses unsafe paths, checks sign-in, roles and callers, and adds the safety headers, but doesn't read the body, and the route is left out of the API docs. Documented in [guide 2](../../../../docs/guide/02-handlers-and-input.md#raw-routes) and the [rath README](../../../../packages/rath/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-text-answer](basic-text-answer.kav) | basic | positive | A lambda gives a text answer |
| n/a | forms | | `raw` is a method with one form; a named function and a lambda are both shown |
| [inputs-pieces.cases.toml](inputs-pieces.cases.toml) | inputs | positive, 7 rows | `:name` and `*name` pieces, decoded; a query value is not a piece |
| [inputs-the-raw-body](inputs-the-raw-body.kav) | inputs | positive | A named function reads the method, a header and the body |
| n/a | nest | | `raw` gives an `App`; used by chaining, as in [mix-left-out-of-the-docs](mix-left-out-of-the-docs.kav) |
| n/a | chain | | shown in [mix-left-out-of-the-docs](mix-left-out-of-the-docs.kav): `get`, `raw` and `docs` in one chain |
| [mix-left-out-of-the-docs](mix-left-out-of-the-docs.kav) | mix | positive | The OpenAPI document leaves the raw route out |
| [edges-head-takes-the-get-route](edges-head-takes-the-get-route.kav) | edges | positive | `HEAD` is answered by the `GET` route |
| [edges-safety-headers-added.cases.toml](edges-safety-headers-added.cases.toml) | edges | positive, 5 rows | An answer built with no headers still gets every safety header |
| [misuse-typed-handler](misuse-typed-handler.kav) | misuse | negative | A typed handler given to `raw` |
| [misuse-text-instead-of-response](misuse-text-instead-of-response.kav) | misuse | negative | A function that gives text, not a `Response` |
| [fails-start-refused.cases.toml](fails-start-refused.cases.toml) | fails | failure, 9 rows | No `auth`, public with roles or callers, a lowercase method, bad patterns: `ready` fails |
| [attack-path-tricks.cases.toml](attack-path-tricks.cases.toml) | attack | failure, 6 rows | `..`, encoded `..`, `%2F`, `%5C`, a byte 0 and `//`: 400 before the function runs |
| [recipes-signed-in-download](recipes-signed-in-download.kav) | recipes | positive | A user's own report: 200, an unknown one 404, no token 401 |
| n/a | places | | `raw` needs no capability; a raw function that serves files or sockets needs its own (see the `files` and `realtime` groups) |
| n/a | stages | | no `require` on `raw` |
