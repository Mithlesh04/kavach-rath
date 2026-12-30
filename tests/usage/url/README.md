# url

Usage cases for Rath's `url` package: percent-encoding (RFC 3986) and query strings, as browsers send them ([package README](../../../packages/url/README.md)). Pure: it needs no capability, so no item needs `places` cases. The router decodes every path segment with `url.decode`, so its refusals are the first line against escape tricks. Cases count hand-written files plus table rows; a matrix counts once.

| Item | Kind | Cases | About |
|---|---|---|---|
| [decode](decode/README.md) | function | 33 | `%XX` back to bytes; bad escapes, text that isn't UTF-8 and a byte 0 refused |
| [encode](encode/README.md) | function | 10 | every byte but the unreserved ones as `%XX`; a matrix of 17 kinds × 4 places |
| [query](query/README.md) | function | 25 | the pairs of a query string, decoded, in order |
| [pair](pair/README.md) | type | 5 | one `name=value` of a query string |
| [url-error](url-error/README.md) | type | 6 | why a piece of a URL can't be decoded |

## Open questions

Cases left out until the package's README or the guide answers these:

1. `UrlError.BadEscape(at:)`: is `at` a byte index or a character index when text before the `%` is not ASCII (`é%zz`)?
2. `query`: a piece with several `=` (`a=1=2`) — is the value `1=2`? A piece with no name (`=v`) — kept with an empty name, or skipped?
3. `query`: is text starting with `?` (`?a=1`) taken as it is (the first name is `?a`), or must callers always cut the `?` off first?
4. `query` with `BadEscape`: is `at` counted from the start of the query string, the piece, or the name or value? The cases print only the variant.
