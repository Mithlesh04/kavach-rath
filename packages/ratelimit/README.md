# ratelimit

Rate limits as token buckets, and finding the real client behind proxies. Pure: no capabilities; a bucket is a small record, so it can live in memory, in Redis or in a database row.

```kavach
use ratelimit
use ratelimit.{Limit}

const limit = Limit(requests: 100, window_ms: 60_000, burst: 20)   // 100 a minute, 20 at once
const taken = ratelimit.take(limit, bucket, now_ms)
if not taken.allowed {
    // answer 429 with retry-after: (taken.retry_after_ms + 999) / 1000
}
save(taken.bucket)
```

| Function | Gives |
|---|---|
| `full(limit, now_ms)` | A full bucket |
| `take(limit, bucket, now_ms) -> Taken` | The bucket after one request, whether it may go ahead, tokens left, when to come back |
| `refill(limit, bucket, now_ms)` | The bucket filled for the time passed, never past full |
| `policy_header(name, limit)`, `state_header(name, taken)` | `RateLimit-Policy` and `RateLimit` values (IETF httpapi draft) |
| `client_address(peer, forwarded_for, trusted)` | The client behind `x-forwarded-for`, trusting it only from listed proxies |
| `network(address)` | The network an address counts as: an IPv6 address by its first 64 bits (`2001:db8:1:2::/64`), which one home or server holds whole; any other address as it is |

Whole numbers only (thousandths of a token), with contracts that bound every input, so `kavach test --deep` finds no overflow. `x-forwarded-for` is never trusted from a peer that isn't a listed proxy: otherwise any client could claim any address and dodge its limit.

Rath wires it into apps with `app.rate_limit(limit, by:)`, per signed-in user or per API key; per client address waits for served requests to carry their peer's address ([kavach-needs.md](../../docs/kavach-needs.md)).

| File | What |
|---|---|
| [src/lib.kav](src/lib.kav) | The package |
| [src/lib.test.kav](src/lib.test.kav) | A client hammering a limit |
