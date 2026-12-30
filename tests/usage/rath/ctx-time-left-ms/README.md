# rath.Ctx.time_left_ms

`ctx.time_left_ms() -> Int?` is what is left of the caller's deadline (`x-timeout-ms`), in milliseconds, to pass on to the calls the handler makes; `none` without one. A deadline is at most five minutes, and a header that isn't a number is ignored. A request whose deadline has already passed gets 504 before its handler runs. Documented in the [rath README](../../../../packages/rath/README.md), [guide 7](../../../../docs/guide/07-services.md#rules-to-follow-now) and [design/architecture](../../../../docs/design/architecture.md#the-path-of-a-request); the cap and the ignored header are `secure.deadline`'s contract ([src/secure.kav](../../../../packages/rath/src/secure.kav)).

Times are never printed: cases print whether the time left is in the range the deadline allows.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-caller-deadline](basic-caller-deadline.kav) | basic | positive | 800 ms given, at most 800 left |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 4 rows | No header, a word, two seconds, past five minutes |
| [nest-budget-of-its-own](nest-budget-of-its-own.kav) | nest | positive | Inside `min`, with a fallback budget |
| n/a | chain | | It gives an optional number; `nest` shows it used |
| [edges-from-context](edges-from-context.kav) | edges | positive | `rath.context` has no deadline: `none` |
| [misuse-optional-as-int](misuse-optional-as-int.kav) | misuse | negative | Kept as `Int` without `??` |
| [fails-spent-deadline](fails-spent-deadline.kav) | fails | failure | `x-timeout-ms: 0` is 504, the handler never runs |
| n/a | attack | | A huge deadline is capped (`past-five-minutes` in `inputs`) |
