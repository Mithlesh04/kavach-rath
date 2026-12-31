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

A pattern without a leading `/`, with an empty piece (`/orders/`, `/a//b`), a name that isn't lowercase letters, digits and `_`, a name written `{id}` or `<id>` instead of `:id`, a name used twice, `*name` not last, a method and pattern already taken, or a named piece called differently from one at the same place (`/users/:id` and `/users/:name/x`). So is a method that isn't a word of capital letters, `A` to `Z`.

## Refused when matching

Paths are split first, then each segment decoded. `.` and `..` (also as `%2e%2e`), `%2F`, `\` and `%5C`, empty segments, bad escapes, a byte 0 and other control characters (`%0D`, `%0A`, `%09`, `%7F`) give `BadPath`: they are refused, never normalised, because that is how traversal and route-check bypasses start.

| File | What |
|---|---|
| [src/lib.kav](src/lib.kav) | `Router`, `Found`, `RouteError`, `new` |
| [src/pattern.kav](src/pattern.kav) | Parsing route patterns |
| [src/path.kav](src/path.kav) | Splitting and decoding request paths safely |
| [src/lib.test.kav](src/lib.test.kav) | Stories: precedence, fallback, 405, unsafe paths, clashes |
