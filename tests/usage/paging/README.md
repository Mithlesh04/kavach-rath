# paging

Usage cases for Rath's `paging` package: pages of results, done safely ([package README](../../../packages/paging/README.md), [guide 2](../../../docs/guide/02-handlers-and-input.md#lists-come-in-pages)). Pure: no capabilities. It keeps two promises of the [security model](../../../docs/design/security-model.md): a page size is always capped (API4), and a cursor is sealed, so a client can neither read nor forge one to reach other rows (API1). Every case uses a fixed 32-byte key and a fixed `now`; no case prints a cursor, whose nonce is new each time. Cases count hand-written files plus table rows; a matrix counts once.

| Item | Kind | Cases | About |
|---|---|---|---|
| [max-size](max-size/README.md) | constant | 5 | the most items a page holds: 100 |
| [size](size/README.md) | function | 13 | a page size from what a client asks: capped, with a default |
| [page](page/README.md) | type | 6 | `Page<T>`: items and the next cursor |
| [cursor-error](cursor-error/README.md) | type | 4 | why a cursor is refused |
| [next-cursor](next-cursor/README.md) | function | 19 | a sealed cursor; `now` and the position at and past their limits |
| [read](read/README.md) | function | 23 | where a cursor resumes; changed, forged, foreign, old and oversized cursors refused |

## Open questions

Answered 2027-01-01 in the [package README](../../../packages/paging/README.md#details): an empty cursor is the first page, an empty position is refused and purpose and position hold at most 1,024 bytes ([next-cursor/misuse-empty-position](next-cursor/misuse-empty-position.kav), [next-cursor/misuse-position-too-long](next-cursor/misuse-position-too-long.kav)), `read` refuses text over 2,048 characters, a wrong key of any length is `Bad`, a line break in a position comes back, a clock behind still reads a cursor, and the cursor is URL-safe ([read/edges-details](read/edges-details.cases.toml), [next-cursor/edges](next-cursor/edges.cases.toml)). None are left.
