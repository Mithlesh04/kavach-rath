# paging.next_cursor

`paging.next_cursor(secret key: Bytes, purpose: String, position: String, now: Int) -> String ! CryptoError`, with `require now >= 0 and now <= 253_402_300_799` and `require not purpose.contains("\n")`: a cursor, sealed with AES-256-GCM, that resumes the list `purpose` after `position` (the last item's sort key). A client can neither read nor forge it; it lasts a day. Documented in the [paging README](../../../../packages/paging/README.md), [src/lib.kav](../../../../packages/paging/src/lib.kav) and [guide 2](../../../../docs/guide/02-handlers-and-input.md#lists-come-in-pages). Every case uses a fixed 32-byte key; none prints a cursor, whose nonce is new each time.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-round-trip](basic-round-trip.kav) | basic | positive | sealed, then read back for the same list |
| n/a | forms | | One way to write it: a function call |
| n/a | layout | | Made by the tool from the other cases |
| [inputs-position-from-last-item](inputs-position-from-last-item.kav) | inputs | positive | the last item's id as the position |
| n/a | types | | Takes `Bytes` and text, gives `String` |
| [nest-in-a-page](nest-in-a-page.kav) | nest | positive | inside the Page a route gives |
| [chain-cursor-is-sealed](chain-cursor-is-sealed.kav) | chain | positive | the text shows neither list nor position |
| n/a | places | | Pure: no capability |
| n/a | mix | | Shown with read in every positive case |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 7 rows | Unicode, `/`, a line break, a long position and one at the 1,024-byte limit; `now` at both limits |
| [misuse-now-out-of-range.cases.toml](misuse-now-out-of-range.cases.toml) | misuse | negative, 3 rows | `now` one past each limit: a compile error |
| [misuse-newline-in-purpose](misuse-newline-in-purpose.kav) | misuse | failure | a list name with a line break: a panic |
| [misuse-empty-position](misuse-empty-position.kav) | misuse | negative | an empty position: a compile error |
| [misuse-position-too-long](misuse-position-too-long.kav) | misuse | failure | over 1,024 bytes with the purpose: a panic |
| [misuse-missing-try](misuse-missing-try.kav) | misuse | negative | a result that can fail used without try |
| [fails-short-key](fails-short-key.kav) | fails | failure | a 16-byte key: BadKey |
| n/a | attack | | Forged and changed cursors are refused by [read](../read/README.md) |
| n/a | recipes | | Shown in [read/recipes-walk-a-list](../read/recipes-walk-a-list.kav) |
| n/a | stages | | The require on `now` at compile time is in misuse; one worked out while running is a panic as Kavach 7.4 says |
