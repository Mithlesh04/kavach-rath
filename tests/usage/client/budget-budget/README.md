# client.budget.Budget

`budget.Budget`: a retry budget for calls to one service, shared by every task and core (gRPC's retry throttling): 10 tokens; each retry costs one, each successful call gives back a tenth, and retries go out only while more than half are left. Its tokens are private: `budget.new_budget` makes one; its methods are `take_retry` and `success`. Documented in [the client README](../../../../packages/client/README.md) and [packages/client/src/budget.kav](../../../../packages/client/src/budget.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-full-budget](basic-a-full-budget.kav) | basic | positive | five retries |
| [forms-in-the-apps-state](forms-in-the-apps-state.kav) | forms | positive | made by `new_budget`, kept in state |
| n/a | layout | | made by the tool from other cases |
| [edges-shared-by-copies](edges-shared-by-copies.kav) | edges | positive | two copies, one budget |
| [misuse-a-literal](misuse-a-literal.kav) | misuse | negative | `Budget(...)` outside its module |
