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

| File | What |
|---|---|
| [src/lib.kav](src/lib.kav) | The package |
