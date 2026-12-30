# client.breaker.Breaker.allow

`Breaker.allow(self, now_ms: Int) -> Bool`: whether a call may go out at `now_ms`: always while closed; never while open, until `open_ms` have passed since it opened; then once, for one trial call. `require now_ms >= 0 and now_ms <= 253_402_300_799_999`. Documented in [the client README](../../../../packages/client/README.md) and [packages/client/src/breaker.kav](../../../../packages/client/src/breaker.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-bad-minute](basic-a-bad-minute.kav) | basic | positive | closed, open, one trial |
| n/a | forms | | one method form |
| n/a | layout | | made by the tool from other cases |
| n/a | inputs | | one time; each time that matters is an edges row |
| n/a | types | | takes `Int`, gives `Bool` |
| [nest-in-a-guard](nest-in-a-guard.kav) | nest | positive | in `if not` |
| n/a | chain | | gives a `Bool`; covered by nest |
| n/a | places | | pure, no capability; shared by tasks: `breaker-breaker-record` |
| [edges-the-end-of-the-open-time.cases.toml](edges-the-end-of-the-open-time.cases.toml) | edges | positive, 4 rows | at, just before and after `open_ms` |
| [misuse-seconds-as-text](misuse-seconds-as-text.kav) | misuse | negative | text for the time |
| n/a | fails | | never fails |
| n/a | attack | | nothing to attack |
| n/a | recipes | | `call` uses it |
| [stages-a-time-before-1970-known-while-compiling](stages-a-time-before-1970-known-while-compiling.kav) | stages | negative | `-1` written: `always-fails` |
| [stages-a-time-before-1970-worked-out-while-running](stages-a-time-before-1970-worked-out-while-running.kav) | stages | failure | the same, worked out: a panic |
