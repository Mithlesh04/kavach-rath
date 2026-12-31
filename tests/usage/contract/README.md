# contract

Usage cases for Rath's `contract` package: a route as a value, with its input, result and error types, shared by the service that answers it and the services that call it ([package README](../../../packages/contract/README.md), [guide 7](../../../docs/guide/07-services.md)). Pure: no capabilities. `parts` places an input's fields in the path, query or body, percent-encoding path pieces so a value can't add a segment. The type `Route` and the function `route` would share the folder `route`, so the types' folders end in `-type`: `route-type`, `parts-type`. Cases count hand-written files plus table rows; a matrix counts once.

| Item | Kind | Cases | About |
|---|---|---|---|
| [route-type](route-type/README.md) | type | 8 | `Route<P, R, E>`: a route as a value; a changed type is a compile error |
| [route](route/README.md) | function | 15 | `contract.route`: a route value; other methods and patterns panic |
| [contract-error](contract-error/README.md) | type | 5 | why an input can't be sent |
| [parts-type](parts-type/README.md) | type | 4 | `Parts`: a request's path and body |
| [parts](parts/README.md) | function | 37 | where an input's fields go; a matrix of 5 methods × 4 pattern shapes |

## Open questions

Answered 2027-01-01 in the [package README](../../../packages/contract/README.md#details): a rest piece keeps its `/`, an empty value is `MissingPiece`, query names and values are percent-encoded and a `null` is left out ([parts/edges-details](parts/edges-details.cases.toml), [parts/attack-a-value-cannot-add-a-parameter](parts/attack-a-value-cannot-add-a-parameter.kav)), `.`, `..` and empty segments are the new `BadPiece` ([parts/fails](parts/fails.cases.toml)), and a `Route` written out is checked by invariants ([route-type/misuse-literal-checked-too](route-type/misuse-literal-checked-too.cases.toml)). None are left.
