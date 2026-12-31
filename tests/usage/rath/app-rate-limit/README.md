# rath.App.rate_limit

`app.rate_limit(limit: ratelimit.Limit, by: throttle.By = throttle.By.User) -> App<S>` gives each signed-in user (or each API key, `By.Header(name:)`, or each client address, `By.Address(proxies:)`) a token bucket: `burst` requests at once, then `requests` more every `window_ms`. Past it, a request gets 429 with `retry-after`; every limited answer says what is left (`ratelimit-policy`, `ratelimit`). Per address, `x-forwarded-for` is believed only from the proxies listed. Documented in [guide 5](../../../../docs/guide/05-security.md#rate-limits), the [rath README](../../../../packages/rath/README.md) and the [ratelimit README](../../../../packages/ratelimit/README.md).

The buckets use the real clock. Every case uses a window of a minute or more and sends its requests at once, so no token comes back while it runs; none prints a time.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-burst-then-429](basic-burst-then-429.kav) | basic | positive | The burst, then 429 with `retry-after` as a problem |
| n/a | forms | | a method with one form; the three `By` values are `inputs` |
| [inputs-per-api-key](inputs-per-api-key.kav) | inputs | positive | Each API key its own bucket |
| [inputs-per-address-behind-proxy](inputs-per-address-behind-proxy.kav) | inputs | positive | Each client behind a listed proxy its own bucket |
| n/a | chain | | `rate_limit` gives the app; every case chains it |
| [edges-burst.cases.toml](edges-burst.cases.toml) | edges | positive, 4 rows | Bursts of 1, 2, 10 and 100: exactly that many pass |
| [edges-policy-header.cases.toml](edges-policy-header.cases.toml) | edges | positive, 6 rows | `ratelimit-policy` for windows of 1 ms to a day, rounded up to seconds |
| [edges-public-route-not-limited](edges-public-route-not-limited.kav) | edges | positive | Per user, a public route isn't limited |
| [misuse-by-as-text](misuse-by-as-text.kav) | misuse | negative | Text where `throttle.By` goes |
| [misuse-limit-as-number](misuse-limit-as-number.kav) | misuse | negative | A number where the `Limit` goes |
| [../throttle-by/attack-forwarded-for-from-a-client.kav](../throttle-by/attack-forwarded-for-from-a-client.kav) | attack | positive | A client's own `x-forwarded-for` is ignored |
| [../throttle-by/attack-forwarded-for-read-from-the-right.kav](../throttle-by/attack-forwarded-for-read-from-the-right.kav) | attack | positive | A fake first hop behind a proxy changes nothing |
| [../throttle-by/attack-two-tokens-one-user.kav](../throttle-by/attack-two-tokens-one-user.kav) | attack | positive | A second token of one user shares the bucket |
| [../throttle-by/attack-refused-without-running.kav](../throttle-by/attack-refused-without-running.kav) | attack | positive | 429 before the handler runs |
| n/a | fails | | the 429 is in `basic` and `attack`; a `Limit` out of range is the `ratelimit` package's invariant |
| n/a | edges | | the cap of 100,000 buckets needs as many callers; checked in `packages/rath/src/throttle.test.kav` |
| n/a | places | | no capability; called where the app is built |
| n/a | stages | | no `require`; the same at every stage |
