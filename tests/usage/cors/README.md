# cors

Usage cases for Rath's `cors` package: cross-origin policies for browsers (the Fetch standard), made hard to get wrong ([package README](../../../packages/cors/README.md), [guide 5](../../../docs/guide/05-security.md#cors)). Pure: no capabilities. It enforces a security rule ([decision 0003](../../../docs/decisions/0003-secure-by-default.md), point 4): origins match exactly or by an explicit `https://*.domain` pattern, `null` is never allowed, `*` with credentials refuses to start, and the `Origin` header is never reflected. The hostile origins of [values.toml](../values.toml) are sent to `allows`, `headers` and `preflight`. Cases count hand-written files plus table rows; a matrix counts once.

| Item | Kind | Cases | About |
|---|---|---|---|
| [policy](policy/README.md) | type | 7 | `Policy`: which sites may call, with safe defaults |
| [policy-error](policy-error/README.md) | type | 9 | `PolicyError`: why a policy is refused |
| [check](check/README.md) | function | 29 | a policy checked at start: every unsafe form refused |
| [allows](allows/README.md) | function | 17 | whether an origin may call; two attack matrices |
| [headers](headers/README.md) | function | 17 | the headers of an ordinary answer; hostile origins never echoed |
| [preflight](preflight/README.md) | function | 19 | the answer to a preflight, or `none`; an attack matrix |

## Open questions

Answered 2027-01-01 in the [package README](../../../packages/cors/README.md#details), each with rows in the tables named: an empty `origins` list is accepted ([check/edges](check/edges.cases.toml)), a default port written out is another origin ([allows/edges](allows/edges.cases.toml)), the origin goes back as the browser sent it and the headers' order is fixed ([headers/edges](headers/edges.cases.toml)), and each `BadOrigin` reason is listed ([policy-error/edges-pattern-reason](policy-error/edges-pattern-reason.cases.toml)). None are left.
