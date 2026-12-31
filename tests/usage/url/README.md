# url

Usage cases for Rath's `url` package: percent-encoding (RFC 3986) and query strings, as browsers send them ([package README](../../../packages/url/README.md)). Pure: it needs no capability, so no item needs `places` cases. The router decodes every path segment with `url.decode`, so its refusals are the first line against escape tricks. Cases count hand-written files plus table rows; a matrix counts once.

| Item | Kind | Cases | About |
|---|---|---|---|
| [decode](decode/README.md) | function | 33 | `%XX` back to bytes; bad escapes, text that isn't UTF-8 and a byte 0 refused |
| [encode](encode/README.md) | function | 10 | every byte but the unreserved ones as `%XX`; a matrix of 17 kinds × 4 places |
| [query](query/README.md) | function | 28 | the pairs of a query string, decoded, in order |
| [pair](pair/README.md) | type | 5 | one `name=value` of a query string |
| [url-error](url-error/README.md) | type | 12 | why a piece of a URL can't be decoded |

## Open questions

Answered 2027-01-01 in the [package README](../../../packages/url/README.md#details): `at` counts bytes from the start of the name or value, a piece splits at its first `=`, a piece with no name is kept, and a leading `?` is not cut off ([query/edges](query/edges.cases.toml), [url-error/edges-where](url-error/edges-where.cases.toml)). None are left.
