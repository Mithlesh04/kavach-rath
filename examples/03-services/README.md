# 03-services

Two services sharing one contract: an orders service, and a caller that places an order with `client.call`, getting back the contract's result type, or its error type to `match` on.

```
kavach run --native src/main.kav
```

The tests run a call end to end with no network: the client builds the request, the orders service answers it through Rath's whole pipeline (sign-in, input checks, the handler, problem details), and the client reads the answer back into the contract's types.

| File | What |
|---|---|
| [src/shop.kav](src/shop.kav) | The contract: types and routes (in a real system, its own package) |
| [src/orders.kav](src/orders.kav) | The orders service |
| [src/main.kav](src/main.kav) | Starts the service and calls it |
| [src/orders.test.kav](src/orders.test.kav) | Calls end to end: a result, a typed error, a refused caller |
