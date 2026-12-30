# paging

Usage cases for Rath's `paging` package: pages of results, done safely ([package README](../../../packages/paging/README.md), [guide 2](../../../docs/guide/02-handlers-and-input.md#lists-come-in-pages)). Pure: no capabilities. It keeps two promises of the [security model](../../../docs/design/security-model.md): a page size is always capped (API4), and a cursor is sealed, so a client can neither read nor forge one to reach other rows (API1). Every case uses a fixed 32-byte key and a fixed `now`; no case prints a cursor, whose nonce is new each time. Cases count hand-written files plus table rows; a matrix counts once.

| Item | Kind | Cases | About |
|---|---|---|---|
| [max-size](max-size/README.md) | constant | 5 | the most items a page holds: 100 |
| [size](size/README.md) | function | 13 | a page size from what a client asks: capped, with a default |
| [page](page/README.md) | type | 6 | `Page<T>`: items and the next cursor |
| [cursor-error](cursor-error/README.md) | type | 4 | why a cursor is refused |
| [next-cursor](next-cursor/README.md) | function | 15 | a sealed cursor; `now` at and past its limits |
| [read](read/README.md) | function | 19 | where a cursor resumes; changed, forged, foreign, old and oversized cursors refused |

## Open questions

Cases left out until the package's README, the guide or a decision answers these:

1. `read` with an empty cursor (`?cursor=` in a query): the first page, as for no cursor, or `Bad`? The doc says `""` comes back for *no* cursor.
2. `next_cursor` with an empty position: `read` then gives `""`, the same as "first page". Should an empty position be refused?
3. `read` refuses a cursor over 2,048 characters, but the limit is in no README. Once it is documented, cases at the limit (2,048) and one past it can be written; today's oversized case passes whatever the limit is.
4. `read` with a key that isn't 32 bytes: `Bad`, or should the key's mistake show (a `CryptoError`)?
5. A position holding a line break comes back whole. Is that promised?
6. `now` earlier than the time a cursor was made (a server whose clock is behind): accepted?
7. Is a cursor's text safe in a query string as it is (URL-safe base64, no `+`, `/` or `=`)? The notes example puts it in `?cursor=…`; the case that sends it in a query assumes so.
