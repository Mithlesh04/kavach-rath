# paging.read

`paging.read(cursor: String?, secret key: Bytes, purpose: String, now: Int) -> String ! CursorError`: where a cursor resumes the list `purpose`, or `""` for no cursor (the first page). A cursor this service didn't make, or one changed, is `Bad`; one made for another list is `WrongList`; one older than a day is `Expired`. Documented in the [paging README](../../../../packages/paging/README.md), [src/lib.kav](../../../../packages/paging/src/lib.kav), [guide 2](../../../../docs/guide/02-handlers-and-input.md#lists-come-in-pages) and [design/security-model.md](../../../../docs/design/security-model.md) (API1, API4). Its own tests (`o-41`, `orders`) are not copied: these use other lists, keys and times. Every case uses a fixed key and a fixed `now`, never the clock.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-first-page](basic-first-page.kav) | basic | positive | no cursor: the first page |
| n/a | forms | | One way to write it: a function call |
| n/a | layout | | Made by the tool from the other cases |
| [inputs-cursor-from-query](inputs-cursor-from-query.kav) | inputs | positive | the cursor from the next request's query |
| n/a | types | | Takes `String?`, gives `String` |
| [nest-in-a-number](nest-in-a-number.kav) | nest | positive | the result turned into an id |
| n/a | chain | | Gives text; nest covers it |
| n/a | places | | Pure: no capability; `now` is passed in |
| n/a | mix | | Shown with url in inputs-cursor-from-query |
| [edges-lifetime.cases.toml](edges-lifetime.cases.toml) | edges | positive, 3 rows | made now, half a day, one second before a day |
| [edges-lifetime-past.cases.toml](edges-lifetime-past.cases.toml) | edges | failure, 3 rows | at a day, one second past, months later: Expired |
| [edges-details.cases.toml](edges-details.cases.toml) | edges | positive, 4 rows | an empty cursor, URL-safe text, a clock behind, a key of another length |
| [misuse-missing-try](misuse-missing-try.kav) | misuse | negative | a result that can fail used without try |
| [misuse-key-as-text](misuse-key-as-text.kav) | misuse | negative | a password where the key's bytes go |
| n/a | fails | | Every refusal is a hostile or old cursor: listed as edges and attack |
| [attack-changed-cursor](attack-changed-cursor.kav) | attack | failure | one character changed: Bad |
| [attack-cut-cursor](attack-cut-cursor.kav) | attack | failure | its end cut off: Bad |
| [attack-plain-position](attack-plain-position.kav) | attack | failure | a plain id as the cursor: Bad |
| [attack-unsealed-cursor](attack-unsealed-cursor.kav) | attack | failure | the right lines, not sealed: Bad |
| [attack-other-key](attack-other-key.kav) | attack | failure | sealed with another key: Bad |
| [attack-other-list](attack-other-list.kav) | attack | failure | made for another list: WrongList |
| [attack-oversized-cursor](attack-oversized-cursor.kav) | attack | failure | 2,049 characters never made here: Bad |
| [recipes-walk-a-list](recipes-walk-a-list.kav) | recipes | positive | 45 orders, page by page |
| n/a | stages | | It has no contract to check while compiling |
