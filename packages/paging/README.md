# paging

Pages of results, done safely. Pure: no capabilities.

- **The page size is always capped:** `paging.size(asked)` gives the default (20) for nothing, at most 100, so no request can ask for a million rows. Unbounded lists are a common finding in code reviews and a common way to overload a service.
- **The cursor is sealed** (AES-256-GCM, from `std.crypto`): a client can neither read it nor forge one to skip a filter or reach another user's rows. A cursor made for one list (`purpose`) is refused by another, and it lasts a day.

```kavach
use paging
use paging.{Page}

type Listing {
    pub cursor: String? = none
    pub limit: Int = 0
}

pub fn list(input: Listing, ctx: Ctx<Shop>) -> Page<Order> ! ApiError {
    const now = time.now_ms() / 1_000
    const after = paging.read(input.cursor, ctx.state.page_key, "orders", now) catch _ => fail ApiError.BadRequest(reason: "a bad cursor")
    const n = paging.size(input.limit)
    const rows = ctx.state.orders.after(ctx.user.id, after, n + 1)     // one more than asked: is there a next page?
    const items = rows.take(n)
    let next: String? = none
    if rows.len() > n {
        next = paging.next_cursor(ctx.state.page_key, "orders", items[n - 1].id, now) catch _ => fail ApiError.Unavailable
    }
    Page(items: items, next: next)
}
```

| Function | Gives |
|---|---|
| `size(asked)` | A page size from 1 to `max_size` |
| `next_cursor(key, purpose, position, now)` | A sealed cursor resuming list `purpose` after `position` |
| `read(cursor?, key, purpose, now) -> String ! CursorError` | Where a cursor resumes (`""` for the first page); `Bad`, `WrongList` or `Expired` |
| `Page<T>` | `items` and `next`: a route's result, described in the API docs like any record |

| File | What |
|---|---|
| [src/lib.kav](src/lib.kav) | The package |
| [src/lib.test.kav](src/lib.test.kav) | Walking a list; forged, reused and old cursors refused |
