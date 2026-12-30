# rath.secure.deadline

`secure.deadline(given: String?, now_ms: Int) -> Int` turns a caller's `x-timeout-ms` (milliseconds left) into a moment of the monotonic clock, `now_ms` plus at most five minutes; `0` for none or for text that isn't a number. `require now_ms >= 0 and now_ms <= 253_402_300_799_999`. `App.handle` uses it so a handler sees what is left of its caller's deadline (`ctx.time_left_ms()`), and answers 504 when it has passed. Documented in [secure.kav](../../../../packages/rath/src/secure.kav), [guide 7](../../../../docs/guide/07-services.md) and [design/services.md](../../../../docs/design/services.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-caller-gives-250-ms](basic-a-caller-gives-250-ms.kav) | basic | positive | 250 ms at 1000 is 1250 |
| n/a | forms | | A function: one way to call it |
| n/a | layout | | Made by the tool from other cases |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 6 rows | A number, `none`, words, a huge number, `0`, read at 0 |
| n/a | types | | Takes `String?` and `Int` only |
| [nest-time-left](nest-time-left.kav) | nest | positive | Inside a subtraction |
| [chain-from-a-header](chain-from-a-header.kav) | chain | positive | A request's header into it, then compared |
| n/a | places | | Pure: no capability, so no place differs |
| n/a | mix | | The attack cases use it through an app |
| [edges-five-minutes.cases.toml](edges-five-minutes.cases.toml) | edges | positive, 3 rows | One under, at and one past the five-minute cap |
| [edges-latest-moment](edges-latest-moment.kav) | edges | positive | The largest `now_ms` the contract allows |
| [misuse-number-for-the-header](misuse-number-for-the-header.kav) | misuse | negative | A number for the header's text |
| [misuse-negative-now](misuse-negative-now.kav) | misuse | negative | A literal moment before 0 breaks the `require` (kavach 7.7) |
| n/a | fails | | Bad text is "no deadline", never an error |
| [attack-timeouts-from-a-client.cases.toml](attack-timeouts-from-a-client.cases.toml) | attack | positive, 4 rows | Huge, overflowing, empty and word timeouts can't hold a handler past five minutes |
| n/a | recipes | | Passing a deadline on is `client`'s and `Ctx`'s, covered there |
| [stages-negative-now-worked-out](stages-negative-now-worked-out.kav) | stages | failure | The same moment worked out while running panics |
