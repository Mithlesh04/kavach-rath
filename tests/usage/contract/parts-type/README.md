# contract.Parts

`contract.Parts { path: String, body: Json? }`: a request's path (with its query string) and JSON body, if any, as [`parts`](../parts/README.md) places an input's fields. Documented in [src/lib.kav](../../../../packages/contract/src/lib.kav) and the [contract README](../../../../packages/contract/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-path-and-body](basic-path-and-body.kav) | basic | positive | path and body of a POST |
| [forms-literal](forms-literal.kav) | forms | positive | written by hand, with and without a body |
| n/a | layout | | Made by the tool from the other cases |
| n/a | inputs | | A record: its fields are shown in forms |
| n/a | types | | No generics; `body` is `Json?` |
| n/a | nest | | Shown in [route/nest-in-parts](../route/nest-in-parts.kav) |
| n/a | chain | | A record without methods of its own |
| n/a | places | | Pure: no capability |
| n/a | mix | | Shown in [parts](../parts/README.md) |
| [edges-get-has-no-body](edges-get-has-no-body.kav) | edges | positive | a GET's body is none |
| [misuse-missing-body](misuse-missing-body.kav) | misuse | negative | body left out |
| n/a | fails | | Making one can't fail |
| n/a | recipes | | Shown in [parts/recipes-build-a-client-request](../parts/recipes-build-a-client-request.kav) |
| n/a | stages | | Nothing in it is checked while compiling |
