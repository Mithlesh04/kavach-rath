# rath.secure.request_id

`secure.request_id(given: String?) -> String` gives the id of a request: the caller's `x-request-id` when it is 8 to 64 letters, digits, `-` or `_`, otherwise a new random one of 43 characters. So a gateway's id follows a request through every service, and a forged id can't break a log line. `App.handle` calls it for every request. Documented in [secure.kav](../../../../packages/rath/src/secure.kav), [decision 0003](../../../../docs/decisions/0003-secure-by-default.md) (rule 7) and [design/architecture.md](../../../../docs/design/architecture.md) (step 1).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-keep-a-safe-id](basic-keep-a-safe-id.kav) | basic | positive | A safe caller's id is kept |
| n/a | forms | | A function: one way to call it |
| n/a | layout | | Made by the tool from other cases |
| [inputs-none-gives-a-new-id](inputs-none-gives-a-new-id.kav) | inputs | positive | `none` gives a new 43-character id each time |
| [inputs-from-a-header](inputs-from-a-header.kav) | inputs | positive | The value of a request's header, present or missing |
| n/a | types | | Takes only `String?`, gives only `String` |
| [nest-in-a-template](nest-in-a-template.kav) | nest | positive | Inside a text template |
| [chain-split-the-id](chain-split-the-id.kav) | chain | positive | Its result split and counted |
| n/a | places | | Pure: no capability, so no place differs |
| [mix-id-in-a-problem](mix-id-in-a-problem.kav) | mix | positive | The id in the header and as a problem's `instance` |
| [edges-length.cases.toml](edges-length.cases.toml) | edges | positive, 5 rows | 7, 8, 64 and 65 characters, and none: at, under and past the limits |
| [edges-characters.cases.toml](edges-characters.cases.toml) | edges | positive, 8 rows | Allowed characters kept; `.`, `/`, `:`, `+`, `=` replaced |
| [misuse-number-for-the-id](misuse-number-for-the-id.kav) | misuse | negative | A number for the id |
| [misuse-no-argument](misuse-no-argument.kav) | misuse | negative | No argument |
| n/a | fails | | It never fails: a bad id is replaced |
| [attack-forged-ids.matrix.toml](attack-forged-ids.matrix.toml) | attack | positive, 10 × 5 full | Forged ids (line breaks, NUL, too long, lookalikes) on public, signed-in, unknown, wrong-method and path-trick requests are replaced |
| n/a | recipes | | The mix case is the real use |
| n/a | stages | | No contract and no compile-time value changes its result |
