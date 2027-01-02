---
title: "router"
nav_order: 15
parent: API
---

{% raw %}
# router

Which route answers a request's method and path. Routes are built once and then only read, so every core reads them at once with no lock. Pure: no capabilities.

```kavach
use router
use router.{Found}

const r0 = router.new()
const r1 = try r0.route("GET", "/orders/:id", 1)
const r2 = try r1.route("GET", "/files/*path", 2)

match r2.find("GET", "/orders/7?full=1") {
    Found.Matched(route, params) => print(`{route} {params}`),   // 1 {"id": "7"}
    Found.NotAllowed(allowed) => print(`405, allow {allowed}`),
    Found.NotFound => print("404"),
    Found.BadPath(error) => print(`400: {error}`),
}
```

## Patterns

| Piece | Matches | Example |
|---|---|---|
| `orders` | That text | `/orders` |
| `:id` | One segment, given as `id` | `/orders/:id` |
| `*path` | The rest of the path (one segment or more), last only | `/files/*path` |

Fixed text wins over `:name`, which wins over `*name`; when a fixed branch fails deeper down, the router tries the named piece (`/orders/latest/items` reaches `/orders/:id/items`). A `HEAD` request takes the `GET` route when there is no `HEAD` one.

## Refused when added

A pattern without a leading `/`, with an empty piece (`/orders/`, `/a//b`), a name that isn't lowercase letters, digits and `_`, a name written `{id}`, `<id>` or `[id]` instead of `:id`, a name used twice, `*name` not last, a method and pattern already taken, or a named piece called differently from one at the same place (`/users/:id` and `/users/:name/x`). So is a method that isn't a word of capital letters, `A` to `Z`.

## Refused when matching

Paths are split first, then each segment decoded. `.` and `..` (also as `%2e%2e`), `%2F`, `\` and `%5C`, empty segments, bad escapes, a byte 0 and other control characters (`%0D`, `%0A`, `%09`, `%7F`) give `BadPath`: they are refused, never normalised, because that is how traversal and route-check bypasses start.

## Details

- **Names from the root.** `router.PathError`, `router.segments`, `router.PatternError`, `router.Piece` and `router.parse` are the same as their long names (`router.path.PathError`, …).
- **A lowercase method** finds no route: `find("get", "/orders")` with a `GET` route gives `NotAllowed(["GET"])`. Rath refuses such a method before it gets here.
- **A double-encoded path** is decoded once: `/files/%252e%252e/secret` gives the segment `%2e%2e`, which is no dot segment, so it is passed on as text. Never decode a segment again; `files.safe_path` takes it as a file name.
- **The order of `params`** is not promised: read a piece by its name.

| File | What |
|---|---|
| [src/lib.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/router/src/lib.kav) | `Router`, `Found`, `RouteError`, `new` |
| [src/pattern.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/router/src/pattern.kav) | Parsing route patterns |
| [src/path.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/router/src/path.kav) | Splitting and decoding request paths safely |
| [src/lib.test.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/router/src/lib.test.kav) | Stories: precedence, fallback, 405, unsafe paths, clashes |

{% endraw %}
