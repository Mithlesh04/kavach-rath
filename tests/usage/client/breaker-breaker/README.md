# client.breaker.Breaker

`breaker.Breaker`: a circuit breaker for calls to one service, shared by every task and core that calls through it. After `failures` server failures in a row (no answer, or 5xx) calls fail at once for `open_ms`; then one trial call goes through, and its result closes or reopens it. Business errors don't count. Its fields are private: `breaker.new_breaker` makes one; its methods are `allow`, `record` and `is_open`. Documented in [the client README](../../../../packages/client/README.md) and [packages/client/src/breaker.kav](../../../../packages/client/src/breaker.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-one-per-service](basic-one-per-service.kav) | basic | positive | closed, then open |
| [forms-in-the-apps-state](forms-in-the-apps-state.kav) | forms | positive | made by `new_breaker`, kept in state |
| n/a | layout | | made by the tool from other cases |
| [edges-shared-by-copies](edges-shared-by-copies.kav) | edges | positive | two copies, one state |
| [misuse-a-literal](misuse-a-literal.kav) | misuse | negative | `Breaker(...)` outside its module |
