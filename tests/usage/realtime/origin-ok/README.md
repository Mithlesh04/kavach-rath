# realtime.origin_ok

`origin_ok(origin: String?, host: String, trusted: [String]) -> Bool`: whether a browser at `origin` may open a socket to a server at `host`. A page over HTTPS on the same host is allowed (over plain HTTP only on this machine: `localhost`, `127.0.0.1`, `[::1]`), and so is one of `trusted` (exact origins or `https://*.domain` patterns, matched as the `cors` package matches them). A request with no `origin` isn't from a browser. The origin `null` is never allowed. It guards against cross-site WebSocket hijacking ([package README](../../../../packages/realtime/README.md), [guide 5](../../../../docs/guide/05-security.md#cors)).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-same-host](basic-same-host.kav) | basic | positive | the server's own host |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 4 rows | a literal, a variable, the request's header, `none` |
| [nest-in-a-handler](nest-in-a-handler.kav) | nest | positive | inside a handler's `if` |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 4 rows | a listed origin, a pattern, a port, several listed |
| [misuse-missing-trusted](misuse-missing-trusted.kav) | misuse | negative | `trusted` has no default here |
| n/a | fails | | pure, gives a `Bool` |
| [attack.cases.toml](attack.cases.toml) | attack | positive, 5 rows | hostile origins from [values.toml](../../values.toml) |
| [attack-pattern-lookalikes.cases.toml](attack-pattern-lookalikes.cases.toml) | attack | positive, 4 rows | names that only look like a listed pattern |
| [attack-null-even-with-a-star](attack-null-even-with-a-star.kav) | attack | positive | `null` with `*` listed |
| [edges-ports-and-case.cases.toml](edges-ports-and-case.cases.toml) | edges | positive, 7 rows | the default port written out; other ports; case; a trailing dot |
