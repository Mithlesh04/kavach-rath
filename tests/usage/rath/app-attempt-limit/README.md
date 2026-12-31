# rath.App.attempt_limit

`app.attempt_limit(limit: Limit, proxies: [String] = []) -> App<S>` counts attempts per client address ([decision 0015](../../../../docs/decisions/0015-production-defaults.md), [guide 5](../../../../docs/guide/05-security.md)): requests to public routes that change something (not `GET`, `HEAD` or `OPTIONS`), and requests whose sign-in fails. Past `limit`, 429 with `retry-after`, and a public route's handler doesn't run. On by default, 30 a minute with bursts of 10. An IPv6 client counts by its /64 (`ratelimit.network`).

`rath.request` makes a request with no peer, which is never counted, so these cases set `peer` with `with`.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-public-post-then-429](basic-public-post-then-429.kav) | basic | positive | Past the burst, 429 with `retry-after`; the handler ran twice |
| [inputs-behind-proxies](inputs-behind-proxies.kav) | inputs | positive | `proxies` listed: each client behind them has its own count |
| [edges-reads-not-counted](edges-reads-not-counted.kav) | edges | positive | A public GET is never counted |
| [attack-guessing-tokens](attack-guessing-tokens.kav) | attack | positive | Failed sign-ins count: 401, 401, then 429; another address signs in |
| [attack-stepping-through-ipv6](attack-stepping-through-ipv6.kav) | attack | positive | Addresses of one /64 share a count; the next /64 doesn't |
| n/a | fails | | the 429 is in `basic` and `attack`; a `Limit` out of range is the `ratelimit` package's invariant |
| n/a | places | | no capability; called where the app is built |
| n/a | edges | | the cap of 100,000 buckets needs as many addresses; checked in `packages/rath/src/throttle.test.kav` |
