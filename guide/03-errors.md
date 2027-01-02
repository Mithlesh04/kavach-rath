---
title: "3. Errors"
nav_order: 3
parent: Guide
---

{% raw %}
# 3. Errors

## Your own error type

An error type is a union. It implements `Status`, which says what each variant means in HTTP:

```kavach
pub type OrderError = NotFound | OutOfStock(item: String) | AlreadyCancelled

extend OrderError: Status {
    fn status(self) -> Int {
        match self {
            OrderError.NotFound => 404,
            OrderError.OutOfStock(_) => 409,
            OrderError.AlreadyCancelled => 409,
        }
    }
}
```

The `match` must cover every variant, so **adding a variant without a status is a compile error**. Every status is in one place, where a reviewer can see it.

A handler fails with `fail`:

```kavach
pub fn create(input: NewOrder, ctx: Ctx<Store>) -> Order ! OrderError {
    if not ctx.state.in_stock(input.item) {
        fail OrderError.OutOfStock(item: input.item)
    }
    ctx.state.place(ctx.user.id, input.item, input.qty)
}
```

## What the client gets

Every error, from your handler or from Rath, is a **problem details** answer (RFC 9457), `application/problem+json`:

```json
{"type":"about:blank","title":"Conflict","status":409,"code":"OutOfStock",
 "instance":"5f2c…","data":{"item":"unicorn"}}
```

| Member | Meaning |
|---|---|
| `status`, `title` | The HTTP status and its name |
| `code` | The variant's name: what programs match on |
| `data` | The variant's fields |
| `errors` | For 422: every field that was wrong |
| `instance` | The request id, also in the `x-request-id` header and your logs |

For a **5xx** status, `data` is never sent: a server error's fields may hold hosts, queries or file names. Rath doesn't even encode the error; its `code` is the variant's name as it prints (or the status's name, for a type with its own `Display`).

Keep secrets out of error types. A 4xx error is written as JSON, and Kavach writes a `secret` field as `"<secret>"` (Kavach spec 2.12), so its value never reaches the caller; but the answer still shows the field is there. Say what failed, not with what.

## Seeing server errors while developing

The log has every server error in full (`HandlerFailed`). While you develop, you can also have it in the answer:

```kavach
const app = rath.app(store).dev_errors(settings.dev)   // `dev` from a setting, false in production
```

Then a handler's 5xx error comes back with its printed form as the problem's `detail`, and a browser gets it as a page. Have your error print what helps: `Unavailable(reason: pg.explain(e))` shows the SQL with a caret under the problem ([chapter 9](09-settings-and-data.html)).

Everything else in the error reaches the caller, so turn it on from a setting, never in code. `app.audit()` reports it while it is on, so the audit test fails until it is off.

## Ready-made errors

For small services, `ApiError` saves writing a type: `BadRequest(reason)` (400), `Unauthorized` (401), `Forbidden` (403), `NotFound` (404), `Conflict(reason)` (409) and `Unavailable` (503). Your own error types give any status from 400 to 599; one outside that range is answered 500.

```kavach
fn greet(input: Greet, ctx: Ctx<NoState>) -> Hello ! ApiError {
    if input.name.len() > 40 {
        fail ApiError.BadRequest(reason: "that name is too long")
    }
    Hello(message: `hello, {input.name}`)
}
```

## Errors Rath answers itself

| Status | When |
|---|---|
| 400 | An unsafe path (`..`, `%2F`, …), a query string that doesn't decode, a body that isn't JSON |
| 401 | A route that needs sign-in, and `auth` refused the request (`www-authenticate: Bearer`) |
| 403 | A CORS preflight from an origin the policy doesn't allow; a user without one of the route's `roles`; a service not in the route's `callers`; a request that changes something, from another site, with cookie sign-in (CSRF) |
| 404, 405 | No route; a route for other methods (`allow` lists them) |
| 413 | A body over the limit, or a large body on a typed route (use a raw route for uploads) |
| 415 | A body not sent as JSON |
| 422 | Input that doesn't fit the record: every problem listed |
| 408, 431, 503 | Kavach's server limits: slow, oversized headers, too many requests at once |

{% endraw %}
