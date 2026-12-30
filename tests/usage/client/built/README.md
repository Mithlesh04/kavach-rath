# client.Built

`client.Built { headers: [Header], body: Bytes }`: a request ready to send: its HTTP/2 headers (`:method`, `:scheme`, `:authority`, `:path`, then the others) and its body. `build` makes one; it is pure, so tests send it through a Rath app's `handle` with no network ([examples/03-services](../../../../examples/03-services/README.md)). Documented in [the client README](../../../../packages/client/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-headers-and-body](basic-headers-and-body.kav) | basic | positive | from `build` |
| [forms-a-literal](forms-a-literal.kav) | forms | positive | an empty literal |
| n/a | layout | | made by the tool from other cases |
| [edges-a-get-has-no-body](edges-a-get-has-no-body.kav) | edges | positive | the input in the query |
| [misuse-body-left-out](misuse-body-left-out.kav) | misuse | negative | a field left out |
