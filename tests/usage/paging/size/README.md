# paging.size

`paging.size(asked: Int) -> Int`, with `ensure result >= 1 and result <= max_size`: a page size from what a client asked for: the default (20) for 0 or less, at most [`max_size`](../max-size/README.md) (100). So no request can ask for a million rows. Documented in the [paging README](../../../../packages/paging/README.md), [guide 2](../../../../docs/guide/02-handlers-and-input.md#lists-come-in-pages) and [design/security-model.md](../../../../docs/design/security-model.md) (API4). Its `example` clauses (0, 1_000_000, 7) are not copied here.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-under-the-cap](basic-under-the-cap.kav) | basic | positive | a size under the cap is kept |
| n/a | forms | | One way to write it: a function call |
| n/a | layout | | Made by the tool from the other cases |
| [inputs-limit-from-query](inputs-limit-from-query.kav) | inputs | positive | the limit from a query string |
| n/a | types | | Takes and gives `Int` |
| [nest-in-a-slice](nest-in-a-slice.kav) | nest | positive | the end of a slice |
| n/a | chain | | Gives an `Int`; nest covers it |
| n/a | places | | Pure: no capability |
| n/a | mix | | Shown with url in inputs-limit-from-query |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 8 rows | at, under and past the cap; negative; the largest Int |
| [misuse-text-limit](misuse-text-limit.kav) | misuse | negative | a limit given as text |
| n/a | fails | | It can't fail |
| [attack-huge-limit-from-query](attack-huge-limit-from-query.kav) | attack | positive | a huge or negative limit from a client is capped |
| n/a | recipes | | Shown in [read/recipes-walk-a-list](../read/recipes-walk-a-list.kav) |
| n/a | stages | | Its ensure holds for every value; nothing to show while compiling |
