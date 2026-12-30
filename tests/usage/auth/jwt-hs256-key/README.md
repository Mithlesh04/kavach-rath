# auth.jwt.hs256_key

`jwt.hs256_key(kid: String, secret shared: Bytes) -> Key`: an HS256 key, for one service that both signs and checks; `require shared.len() >= 32`. The secret is kept only in the key's private `signing` bytes, and `checking` is empty, so a key printed or handed on never shows it. Documented in [the auth README](../../../../packages/auth/README.md#signed-tokens-authjwt) and [packages/auth/src/jwt.kav](../../../../packages/auth/src/jwt.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-one-service-signs-and-checks](basic-one-service-signs-and-checks.kav) | basic | positive | signs and checks |
| n/a | forms | | one function form |
| n/a | layout | | made by the tool from other cases |
| [inputs-a-secret-from-base64-text](inputs-a-secret-from-base64-text.kav) | inputs | positive | a stored secret, decoded |
| n/a | types | | takes `String` and `Bytes`, gives `Key` |
| [nest-checking-is-empty](nest-checking-is-empty.kav) | nest | positive | a field read from the call |
| n/a | chain | | covered by nest |
| n/a | places | | pure, no capability |
| [edges-secret-length.cases.toml](edges-secret-length.cases.toml) | edges | positive, 4 rows | 32, 33, 64 and 1,024 bytes |
| [edges-secret-length-past.cases.toml](edges-secret-length-past.cases.toml) | edges | failure, 3 rows | 31, 16 and 0 bytes break the `require` |
| [misuse-a-password-for-the-secret](misuse-a-password-for-the-secret.kav) | misuse | negative | text instead of bytes |
| n/a | fails | | never fails: a short secret breaks a `require` (edges) |
| [attack-the-secret-never-shows](attack-the-secret-never-shows.kav) | attack | positive | what other code can read of the key holds no secret byte |
| n/a | recipes | | covered by `verify`'s cases |
| n/a | stages | | its `require` compares a length, not a parameter: always checked while running (kavach 7.7) |
