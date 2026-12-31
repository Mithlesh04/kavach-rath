# ratelimit

Usage cases for the `ratelimit` package: rate limits as token buckets, the `RateLimit` header values, and finding the real client behind proxies ([package README](../../../packages/ratelimit/README.md), [guide 5](../../../docs/guide/05-security.md#rate-limits)). The package is pure: no capabilities, no clock. Every case passes its own moments (`now_ms`), so none reads the real clock and every result is fixed. Format: [format.md](../format.md).

Expected results come from the package README, the guide, the security model and each function's own `require`, `ensure` and `example` clauses. Cases use rates whose thousandths divide evenly, so no result depends on how a fraction is rounded.

| Item | Kind | Cases | About |
|---|---|---|---|
| [ratelimit.Limit](limit/README.md) | type | 22 | how fast a client may go; invariants on every field |
| [ratelimit.Bucket](bucket/README.md) | type | 13 | tokens in thousandths and when they were filled |
| [ratelimit.latest](latest/README.md) | constant | 7 | the last moment buckets handle |
| [ratelimit.Taken](taken/README.md) | type | 12 | what taking a token gave |
| [ratelimit.full](full/README.md) | function | 14 | a full bucket |
| [ratelimit.refill](refill/README.md) | function | 20 | a bucket filled for the time passed |
| [ratelimit.take](take/README.md) | function | 23 and 1 matrix | one request against a limit; the burst, the rate, a flood |
| [ratelimit.policy_header](policy-header/README.md) | function | 12 | the `RateLimit-Policy` value |
| [ratelimit.state_header](state-header/README.md) | function | 12 | the `RateLimit` value |
| [ratelimit.client_address](client-address/README.md) | function | 25 and 1 matrix | the client behind trusted proxies; forged `x-forwarded-for` refused |
| [ratelimit.network](network/README.md) | function | 8 | an IPv6 client counted by its /64 |

`ratelimit.host_only` is `pub`, not `pub(out)`: other packages can't call it, which [a misuse case](client-address/misuse-host-only-not-offered.kav) shows. `app.rate_limit` and `throttle.By` belong to the `rath` group.

## Open questions

- **Rounding.** `refill` adds `requests` tokens every `window_ms`, in thousandths. How is a fraction of a thousandth rounded (one millisecond at one request a minute adds 1/60 of a thousandth)? And is it lost, or kept for the next refill? The docs don't say, so no case uses such a rate.
- **`at_ms` when the clock goes back.** A refill at a moment before the bucket's `at_ms` adds nothing (the `ensure`), but what `at_ms` becomes is not documented. Cases print only `milli` there.
- **Seconds in the headers.** `state_header`'s example rounds 1,500 ms up to 2 s, and the README rounds `retry-after` up. Is `t` always rounded up (1 ms gives 1)? And how is a window under a second shown in `policy_header` (`w=0` or `w=1`)? Cases use whole seconds only.
- **Policy names.** What does `policy_header` do with a name holding `"`, `;` or a line break, or an empty name? The IETF draft wants a token or a quoted string; the README doesn't say whether the package checks it.
- **Every hop trusted.** When every address in `x-forwarded-for` is a trusted proxy, `client_address` gives the peer. Is that the rule, or should the leftmost address count? Only the example with no header (`none`) is documented; an empty header from a proxy is the same question.
- **Invariants and known values.** Is `ratelimit.Limit(requests: 0, window_ms: 1_000, burst: 1)`, written out, a compile error (as a `require` broken by known values is, Kavach 7.7) or a panic when it runs? Cases pass such values through a function's parameter, so they panic either way; a `stages` case waits for the answer.
