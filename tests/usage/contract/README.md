# contract

Usage cases for Rath's `contract` package: a route as a value, with its input, result and error types, shared by the service that answers it and the services that call it ([package README](../../../packages/contract/README.md), [guide 7](../../../docs/guide/07-services.md)). Pure: no capabilities. `parts` places an input's fields in the path, query or body, percent-encoding path pieces so a value can't add a segment. The type `Route` and the function `route` would share the folder `route`, so the types' folders end in `-type`: `route-type`, `parts-type`. Cases count hand-written files plus table rows; a matrix counts once.

| Item | Kind | Cases | About |
|---|---|---|---|
| [route-type](route-type/README.md) | type | 5 | `Route<P, R, E>`: a route as a value; a changed type is a compile error |
| [route](route/README.md) | function | 15 | `contract.route`: a route value; other methods and patterns panic |
| [contract-error](contract-error/README.md) | type | 5 | why an input can't be sent |
| [parts-type](parts-type/README.md) | type | 4 | `Parts`: a request's path and body |
| [parts](parts/README.md) | function | 25 | where an input's fields go; a matrix of 5 methods × 4 pattern shapes |

## Open questions

Cases left out until the package's README, the guide or a decision answers these:

1. A rest piece (`*path`) whose value holds `/`: `parts` keeps the slashes and encodes each piece (`a/b c` gives `a/b%20c`), but the README says only "percent-encoded". Is that the rule?
2. A named piece whose value is empty text (`{"id": ""}`): refused as `MissingPiece`? Not documented.
3. Query values for `GET` and `DELETE`: are names and values percent-encoded (a space as `%20`, `&` as `%26`)? The README says only "the rest into the query string". This is the client's half of the query-injection defence, so it deserves a line and an attack case.
4. A `null` field of a `GET`'s input (an optional left `none`): left out of the query string? Not documented.
5. A path piece whose value is `..` or `.`: `url.encode` keeps dots, so `{"id": ".."}` gives `/orders/..`, which the server's router refuses as a dot segment. Should `parts` refuse it first?
6. `contract.route` refuses `HEAD`, `OPTIONS` and lowercase methods with a panic, but a `Route` written as a literal skips that require (`Route(method: "get", …)`). Is the literal meant to be allowed?
