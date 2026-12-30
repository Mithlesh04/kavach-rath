# paging.max_size

`pub(out) const max_size = 100`: the most items a page holds. [`size`](../size/README.md) never gives more. The default page size (20) and a cursor's lifetime (a day) are `pub` only, not offered to other packages. Documented in the [paging README](../../../../packages/paging/README.md) and [guide 2](../../../../docs/guide/02-handlers-and-input.md#lists-come-in-pages).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-value](basic-value.kav) | basic | positive | it is 100 |
| n/a | forms | | A constant: one way to name it |
| n/a | layout | | Made by the tool from the other cases |
| n/a | inputs | | A constant takes nothing |
| n/a | types | | An `Int` |
| [nest-in-a-message](nest-in-a-message.kav) | nest | positive | read inside a template |
| n/a | chain | | A number; nest covers it |
| n/a | places | | Pure: no capability |
| n/a | mix | | Shown with size in edges-at-the-cap |
| [edges-at-the-cap](edges-at-the-cap.kav) | edges | positive | at the cap, one past it, one under it |
| [misuse-assign](misuse-assign.kav) | misuse | negative | a program tries to raise it |
| [misuse-default-size-not-offered](misuse-default-size-not-offered.kav) | misuse | negative | the default size isn't offered |
| n/a | fails | | A constant can't fail |
| n/a | attack | | Shown in [size/attack-huge-limit-from-query](../size/attack-huge-limit-from-query.kav) |
| n/a | recipes | | Shown in [read/recipes-walk-a-list](../read/recipes-walk-a-list.kav) |
| n/a | stages | | Its value is known while compiling everywhere |
