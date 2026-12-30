# rath.App.cors

`app.cors(policy: cors.Policy) -> App<S>` lets browser pages from the origins `policy` allows call the API. CORS is off until it is called. Every answer then says `vary: origin`, and an allowed origin gets the allow headers; a preflight is answered from the app's routes (204), or refused (403). An unsafe policy stops the app at `ready` (`StartError.BadCors`). Documented in [guide 5](../../../../docs/guide/05-security.md#cors), [decision 0003](../../../../docs/decisions/0003-secure-by-default.md), the [rath README](../../../../packages/rath/README.md) and the [cors README](../../../../packages/cors/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-allowed-origin](basic-allowed-origin.kav) | basic | positive | An allowed origin gets `access-control-allow-origin` and `vary: origin` |
| n/a | forms | | a method with one form |
| [inputs-policies.cases.toml](inputs-policies.cases.toml) | inputs | positive, 7 rows | Exact origins, credentials, subdomain patterns, `*`, two origins, a port |
| [inputs-preflight.cases.toml](inputs-preflight.cases.toml) | inputs | positive, 4 rows | Preflights answered 204 with the route's own method |
| n/a | chain | | `cors` gives the app; every case chains routes after it |
| [edges-no-origin-sent](edges-no-origin-sent.kav) | edges | positive | No `origin`: only `vary: origin` |
| [edges-off-without-policy](edges-off-without-policy.kav) | edges | positive | No policy: no allow header, preflights 403 |
| [misuse-origins-as-a-list](misuse-origins-as-a-list.kav) | misuse | negative | A list of origins where a `Policy` goes |
| [fails-preflight.cases.toml](fails-preflight.cases.toml) | fails | failure, 4 rows | A method not routed, a header not allowed, no route: 403 |
| [fails-unsafe-policy.cases.toml](fails-unsafe-policy.cases.toml) | fails | failure, 5 rows | `*` with credentials, a path, no scheme, `null`, a negative `max_age`: `BadCors` |
| [attack-origins.cases.toml](attack-origins.cases.toml) | attack | failure, 5 rows | Another site, `null`, look-alike names, plain http: no allow header |
| [attack-preflight-origins.cases.toml](attack-preflight-origins.cases.toml) | attack | failure, 5 rows | The same origins' preflights: 403 |
| [../signin-session-cookie/mix-cors-origin-with-credentials.kav](../signin-session-cookie/mix-cors-origin-with-credentials.kav) | mix | positive | With cookie sign-in, an origin allowed with credentials passes the cross-site check |
| n/a | places | | no capability; called where the app is built |
| n/a | stages | | no `require`; the policy is checked by `ready`, the same at every stage |
