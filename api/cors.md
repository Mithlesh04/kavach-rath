---
title: "cors"
nav_order: 6
parent: API
---

{% raw %}
# cors

Cross-origin policies for browsers (the Fetch standard), made hard to get wrong. Pure: no capabilities.

```kavach
use cors

const policy = try cors.check(cors.Policy(origins: ["https://shop.example.com", "https://*.example.com"], credentials: true))
cors.allows(policy, "https://a.example.com")             // true
cors.allows(policy, "https://shop.example.com.evil.io")  // false
```

| Function | Gives |
|---|---|
| `check(policy) -> Policy ! PolicyError` | The policy, or why it is unsafe: `*` with credentials, an origin with a path, `null`, a bad pattern, a negative `max_age`. Call it when the program starts |
| `allows(policy, origin) -> Bool` | Whether a browser origin may call |
| `headers(policy, origin?) -> [Header]` | Headers for an ordinary answer: always `vary: origin`, then the allow headers when the origin is allowed |
| `preflight(policy, origin, method, wanted_headers, methods) -> [Header]?` | The answer to a preflight, or `none` to refuse it |

## Matching rules

- An origin is `scheme://host[:port]`, compared without regard to case.
- `https://*.example.com` matches `https://a.example.com` and `https://a.b.example.com`; not `https://example.com`, not `https://evilexample.com`, not another scheme or port.
- `*` matches any origin when the policy has no credentials, and is sent as `*`. With credentials `check` refuses it, and a policy that skipped `check` gets no match from it.
- `null` (sandboxed pages, files) is never allowed.

## Details

- **No origins.** `check` accepts a policy with an empty `origins` list: no site may call.
- **A default port written out** (`https://shop.example:443`) is another origin than `https://shop.example`, both ways round. Browsers never write it in `Origin`, so the match stays exact.
- **The origin sent back** in `access-control-allow-origin` is the one the browser sent, as it sent it (`HTTPS://A.Example` stays so), because browsers compare it exactly.
- **The order of the headers** of `headers` is `vary`, `access-control-allow-origin`, `access-control-allow-credentials`, `access-control-expose-headers`, each only when it applies.
- **`BadOrigin`'s reasons:** "the origin null is never allowed: sandboxed pages and files send it", "an origin starts with https:// or http://", "an origin has no path", and "a pattern is *. followed by a domain" (for `https://*`, `https://a.*.com` or `https://`).

The tests are the attacks: substring tricks, scheme downgrade, unexpected ports, `null`.

| File | What |
|---|---|
| [src/lib.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/cors/src/lib.kav) | The package |

{% endraw %}
