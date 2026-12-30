# client.links.Links

`links.Links`: the HTTP/2 connections kept for calls to services, one per service, shared by every call and every task. A connection is made by the first call to a service, and again when the server says it is going away or the connection breaks; calls from many tasks go out on it at once. Its connections are private: `links.new()` makes one; its methods are `find`, `keep` and `size`; `call` takes it as `links:`. Documented in [the client README](../../../../packages/client/README.md), [guide 7](../../../../docs/guide/07-services.md#rules-to-follow-now) and [packages/client/src/links.kav](../../../../packages/client/src/links.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-none-kept-yet](basic-none-kept-yet.kav) | basic | positive | a new one is empty |
| [forms-in-the-apps-state](forms-in-the-apps-state.kav) | forms | positive | made by `new`, kept in state |
| n/a | layout | | made by the tool from other cases |
| [edges-shared-by-copies](edges-shared-by-copies.kav) | edges | positive | two copies, one set of connections (`Needs: net`) |
| [misuse-a-literal](misuse-a-literal.kav) | misuse | negative | `Links(...)` outside its module |
