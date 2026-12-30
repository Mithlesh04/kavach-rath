# rath.throttle.By

`throttle.By = User | Header(name: String) | Address(proxies: [String])` says whose token bucket a request takes from, in `app.rate_limit(limit, by: throttle.By.User)`: its signed-in user's, the value of a header such as `x-api-key` (hashed before use), or its client's address. Behind proxies, `x-forwarded-for` is believed only from the addresses listed, read from the right, so a client can't pick its own bucket. A request with none of these isn't limited. Past the limit: 429 with `retry-after`; every answer says `RateLimit-Policy` and `RateLimit`. Documented in [throttle.kav](../../../../packages/rath/src/throttle.kav), the [package README](../../../../packages/rath/README.md) and [guide 5](../../../../docs/guide/05-security.md#rate-limits).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-per-api-key](basic-per-api-key.kav) | basic | positive | Per API key: 200, then 429 |
| [forms-each-variant](forms-each-variant.kav) | forms | positive | Every variant, and how it prints |
| [forms-default-is-per-user](forms-default-is-per-user.kav) | forms | positive | `by:` left out is per user |
| n/a | layout | | Made by the tool from other cases |
| [inputs-proxies-from-a-setting](inputs-proxies-from-a-setting.kav) | inputs | positive | Proxies from a setting's text |
| [nest-chosen-in-an-if](nest-chosen-in-an-if.kav) | nest | positive | Chosen by an `if` inside the call |
| [mix-each-key-its-own-bucket](mix-each-key-its-own-bucket.kav) | mix | positive | Two keys, two buckets |
| [edges-burst.cases.toml](edges-burst.cases.toml) | edges | positive, 5 rows | Under, at and one past bursts of 1, 2 and 3 |
| [edges-not-limited.cases.toml](edges-not-limited.cases.toml) | edges | positive, 3 rows | No user, no header, no address: not limited |
| [misuse-header-without-a-name](misuse-header-without-a-name.kav) | misuse | negative | `Header` without `name` |
| [misuse-proxies-as-text](misuse-proxies-as-text.kav) | misuse | negative | Proxies as one text |
| [misuse-match-misses-a-way](misuse-match-misses-a-way.kav) | misuse | negative | A `match` without `Address` |
| [attack-forwarded-for-from-a-client](attack-forwarded-for-from-a-client.kav) | attack | positive | A client's own `x-forwarded-for` is ignored |
| [attack-forwarded-for-read-from-the-right](attack-forwarded-for-read-from-the-right.kav) | attack | positive | A fake first hop behind a proxy changes nothing |
| [attack-two-tokens-one-user](attack-two-tokens-one-user.kav) | attack | positive | A second token of one user shares the bucket |
| [attack-refused-without-running](attack-refused-without-running.kav) | attack | positive | 429 as problem details, `retry-after`, the policy header, the handler not run |
