# rath.secure.headers

`secure.headers(private: Bool) -> [Header]` gives the headers every API answer carries unless its handler set its own: `x-content-type-options: nosniff`, `x-frame-options: DENY`, `referrer-policy: no-referrer`, `content-security-policy: default-src 'none'; frame-ancestors 'none'` and `cross-origin-resource-policy: same-origin`; with `private`, also `cache-control: no-store`. `App.handle` adds them to every answer, private for a signed-in user. Documented in [secure.kav](../../../../packages/rath/src/secure.kav), [design/security-model.md](../../../../docs/design/security-model.md) (Output) and [decision 0003](../../../../docs/decisions/0003-secure-by-default.md) (rule 6).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-public-answer-headers](basic-public-answer-headers.kav) | basic | positive | The five headers, by name and value |
| n/a | forms | | A function: one way to call it |
| n/a | layout | | Made by the tool from other cases |
| [inputs-private-from-a-user](inputs-private-from-a-user.kav) | inputs | positive | `private` from `User.signed_in()` |
| n/a | types | | Takes only `Bool` |
| [nest-in-a-condition](nest-in-a-condition.kav) | nest | positive | Searched inside an `if` |
| [chain-names-joined](chain-names-joined.kav) | chain | positive | Names mapped and joined |
| n/a | places | | Pure: no capability, so no place differs |
| [mix-a-handler-sets-its-own](mix-a-handler-sets-its-own.kav) | mix | positive | A raw route's own `x-frame-options` is kept, the rest added |
| [edges-private-adds-no-store](edges-private-adds-no-store.kav) | edges | positive | 5 headers, or 6 with `no-store` |
| [misuse-text-for-private](misuse-text-for-private.kav) | misuse | negative | Text for the `Bool` |
| n/a | fails | | It never fails |
| [attack-every-answer.matrix.toml](attack-every-answer.matrix.toml) | attack | positive, 8 × 5 full | Every header on 200, 401, 404, 405, 400 and handler-error answers |
| [attack-signed-in-not-cached.cases.toml](attack-signed-in-not-cached.cases.toml) | attack | positive, 4 rows | `no-store` on signed-in answers only |
| n/a | recipes | | The attack cases are the real use, through an app |
| n/a | stages | | No contract and no compile-time value changes its result |
