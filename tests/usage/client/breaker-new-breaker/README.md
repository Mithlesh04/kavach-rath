# client.breaker.new_breaker

`breaker.new_breaker(failures: Int = 5, open_ms: Int = 10_000) -> Breaker`: a closed circuit breaker that opens after `failures` server failures in a row, for `open_ms`. `require failures >= 1 and failures <= 1_000`, `require open_ms >= 1 and open_ms <= 3_600_000`. Keep one per service in the app's state. Documented in [the client README](../../../../packages/client/README.md) and [packages/client/src/breaker.kav](../../../../packages/client/src/breaker.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-defaults](basic-defaults.kav) | basic | positive | 5 failures, 10 seconds |
| n/a | forms | | named and positional arguments are inputs rows |
| n/a | layout | | made by the tool from other cases |
| [inputs-named-and-positional.cases.toml](inputs-named-and-positional.cases.toml) | inputs | positive, 4 rows | named, positional, each default |
| n/a | types | | takes `Int`s, gives `Breaker` |
| [nest-in-a-record](nest-in-a-record.kav) | nest | positive | inside a record literal |
| n/a | chain | | covered by nest |
| n/a | places | | pure, no capability |
| [edges-limits.cases.toml](edges-limits.cases.toml) | edges | positive, 4 rows | 1 and 1,000 failures; 1 ms and an hour |
| [edges-limits-past.cases.toml](edges-limits-past.cases.toml) | edges | failure, 4 rows | one past each limit, worked out: a panic |
| [misuse-open-time-as-text](misuse-open-time-as-text.kav) | misuse | negative | `"10s"` |
| n/a | fails | | never fails |
| n/a | attack | | nothing to attack |
| n/a | recipes | | `call/mix-a-breaker-through-an-outage` |
| [stages-no-failures-known-while-compiling](stages-no-failures-known-while-compiling.kav) | stages | negative | `failures: 0` written: `always-fails` |
