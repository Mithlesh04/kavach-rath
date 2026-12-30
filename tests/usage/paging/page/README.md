# paging.Page

`paging.Page<T> { items: [T], next: String? }`: a page of `T`s and the cursor to the next page (`none` on the last). A route's result, described in the API docs like any record. Documented in the [paging README](../../../../packages/paging/README.md) and [guide 2](../../../../docs/guide/02-handlers-and-input.md#lists-come-in-pages); [examples/07-notes-sqlite](../../../../examples/07-notes-sqlite/README.md) uses it.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-items-and-next](basic-items-and-next.kav) | basic | positive | items and the next cursor |
| [forms-type-written](forms-type-written.kav) | forms | positive | the item type written or inferred |
| [forms-as-json](forms-as-json.kav) | forms | positive | written to JSON as a route's result |
| n/a | layout | | Made by the tool from the other cases |
| n/a | inputs | | A record: its fields are shown in forms |
| n/a | types | | Shown in forms-type-written and forms-as-json: `Int`, `String` and a record as `T` |
| n/a | nest | | Shown in [next-cursor/nest-in-a-page](../next-cursor/nest-in-a-page.kav) |
| n/a | chain | | A record without methods of its own |
| n/a | places | | Pure: no capability |
| n/a | mix | | Shown in [read/recipes-walk-a-list](../read/recipes-walk-a-list.kav) |
| [edges-empty-last-page](edges-empty-last-page.kav) | edges | positive | no items, no next |
| [misuse-missing-next](misuse-missing-next.kav) | misuse | negative | next left out |
| [misuse-wrong-item-type](misuse-wrong-item-type.kav) | misuse | negative | numbers in a page of text |
| n/a | fails | | Making one can't fail |
| n/a | recipes | | Shown in [read/recipes-walk-a-list](../read/recipes-walk-a-list.kav) |
| n/a | stages | | Nothing in it is checked while compiling |
