# auth.jwt.public_key

`jwt.public_key(kid: String, alg: Algorithm, checking: Bytes) -> Key`: a key that only checks, from a public key; `require alg == Algorithm.EdDSA or alg == Algorithm.ES256` (RSA keys come from `rsa_key`). A service trusts its callers' public halves with it. Documented in [guide 5](../../../../docs/guide/05-security.md#signed-tokens-in-one-line), [guide 7](../../../../docs/guide/07-services.md#who-may-call) and [packages/auth/src/jwt.kav](../../../../packages/auth/src/jwt.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-check-only](basic-check-only.kav) | basic | positive | checks a token its signing key made |
| n/a | forms | | one function form |
| n/a | layout | | made by the tool from other cases |
| [inputs-both-algorithms.cases.toml](inputs-both-algorithms.cases.toml) | inputs | positive, 2 rows | EdDSA and ES256 public halves |
| n/a | types | | takes `String`, `Algorithm`, `Bytes`; gives `Key` |
| [nest-in-the-key-list](nest-in-the-key-list.kav) | nest | positive | inside `verify`'s key list |
| n/a | chain | | covered by nest |
| n/a | places | | pure, no capability |
| [edges-wrong-bytes](edges-wrong-bytes.kav) | edges | failure | two bytes taken; nothing they check passes |
| [misuse-other-algorithms.cases.toml](misuse-other-algorithms.cases.toml) | misuse | failure, 3 rows | RS256, PS256 and HS256 break the `require` |
| n/a | fails | | never fails: a bad algorithm is a broken `require` (misuse) |
| n/a | attack | | the attacks are `verify`'s |
| n/a | recipes | | covered by `rath.App.auth_jwt`, under `rath/` |
| n/a | stages | | its `require` compares variants, not numbers: always checked while running (kavach 7.7) |
