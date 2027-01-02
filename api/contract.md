---
title: "contract"
nav_order: 5
parent: API
---

{% raw %}
# contract

Service contracts: a route as a value, with its input, result and error types, shared by the service that answers it and the services that call it. Pure and small, so a contract package depends on almost nothing.

```kavach
use contract
use contract.{Route}

// A contract package's names are used by other packages: `pub(out)`.
pub(out) type NewOrder { … }
pub(out) type Order { … }
pub(out) type OrderError = NotFound | OutOfStock(item: String)

pub(out) fn create_order() -> Route<NewOrder, Order, OrderError> {
    contract.route("POST", "/orders")
}
```

The service answers it with Rath, `app.serve(shop.create_order(), create, status: 201)`, and callers call it with the `client` package, `client.call(target, shop.create_order(), input)`. A change to `NewOrder`, `Order` or `OrderError` is then a compile error in every caller.

| Function | Gives |
|---|---|
| `route<P, R, E>(method, pattern)` | A route value |
| `parts(method, pattern, input) -> Parts ! ContractError` | Where an input's fields go: named pieces into the path (percent-encoded), the rest into the query (`GET`, `DELETE`) or the JSON body |

## Details

- **Route values are checked however they are made:** the method is one of `GET`, `POST`, `PUT`, `PATCH`, `DELETE` in capitals and the pattern starts with `/`, invariants of `Route`, so `Route(method: "get", …)` written out is refused as `contract.route("get", …)` is.
- **A named piece** needs a value that isn't empty: `{"id": ""}` is `MissingPiece`, as no value is.
- **A rest piece** (`*path`) keeps its `/` and encodes each segment: `a/b c` gives `a/b%20c`.
- **`.`, `..` and empty segments** in a piece are `BadPiece`: the server's router refuses them, so the call fails before it is sent.
- **The query string** of a `GET` or `DELETE` has each name and value percent-encoded (`url.encode`: a space is `%20`, `&` is `%26`, `=` is `%3D`), so a value can never add a parameter. A field that is `null` is left out.

| File | What |
|---|---|
| [src/lib.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/contract/src/lib.kav) | The package |

{% endraw %}
