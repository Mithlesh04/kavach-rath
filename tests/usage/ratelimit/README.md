# ratelimit

Usage cases for the `ratelimit` package: rate limits as token buckets, the `RateLimit` header values, and finding the real client behind proxies ([package README](../../../packages/ratelimit/README.md), [guide 5](../../../docs/guide/05-security.md#rate-limits)). The package is pure: no capabilities, no clock. Every case passes its own moments (`now_ms`), so none reads the real clock and every result is fixed. Format: [format.md](../format.md).

Expected results come from the package README, the guide, the security model and each function's own `require`, `ensure` and `example` clauses. Cases use rates whose thousandths divide evenly, so no result depends on how a fraction is rounded.

| Item | Kind | Cases | About |
|---|---|---|---|
| [ratelimit.Limit](limit/README.md) | type | 23 | how fast a client may go; invariants on every field |
| [ratelimit.Bucket](bucket/README.md) | type | 13 | tokens in thousandths and when they were filled |
| [ratelimit.latest](latest/README.md) | constant | 7 | the last moment buckets handle |
| [ratelimit.Taken](taken/README.md) | type | 12 | what taking a token gave |
| [ratelimit.full](full/README.md) | function | 14 | a full bucket |
| [ratelimit.refill](refill/README.md) | function | 22 | a bucket filled for the time passed |
| [ratelimit.take](take/README.md) | function | 23 and 1 matrix | one request against a limit; the burst, the rate, a flood |
| [ratelimit.policy_header](policy-header/README.md) | function | 14 | the `RateLimit-Policy` value |
| [ratelimit.state_header](state-header/README.md) | function | 13 | the `RateLimit` value |
| [ratelimit.name_ok](name-ok/README.md) | function | 10 | whether a policy name fits the headers |
| [ratelimit.client_address](client-address/README.md) | function | 27 and 1 matrix | the client behind trusted proxies; forged `x-forwarded-for` refused |
| [ratelimit.network](network/README.md) | function | 8 | an IPv6 client counted by its /64 |

`ratelimit.host_only` is `pub`, not `pub(out)`: other packages can't call it, which [a misuse case](client-address/misuse-host-only-not-offered.kav) shows. `app.rate_limit` and `throttle.By` belong to the `rath` group.

## Answered questions

The questions this group had (rounding, a clock going back, seconds in the headers, policy names, every hop a proxy, known values) are answered in the [package README](../../../packages/ratelimit/README.md#the-details), each with a case.
