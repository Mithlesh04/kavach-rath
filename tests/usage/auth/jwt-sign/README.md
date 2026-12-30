# auth.jwt.sign

`jwt.sign(claims: Claims, key: Key) -> String ! JwtError`: the token for `claims`, signed with `key`, its header naming the key's algorithm and `kid`. A key that only checks (`public_key`, `rsa_key`) fails with `CantSign`. Documented in [the auth README](../../../../packages/auth/README.md#signed-tokens-authjwt) and [packages/auth/src/jwt.kav](../../../../packages/auth/src/jwt.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-sign-then-verify](basic-sign-then-verify.kav) | basic | positive | three parts, taken back by `verify` |
| [basic-algorithms.matrix.toml](basic-algorithms.matrix.toml) | basic | positive; matrix | EdDSA, ES256, HS256 × the claims' shapes |
| n/a | forms | | one function form |
| n/a | layout | | made by the tool from other cases |
| [inputs-claims-with-changes](inputs-claims-with-changes.kav) | inputs | positive | claims made with `with` |
| n/a | types | | takes and gives the package's own types and `String` |
| [nest-in-a-header-value](nest-in-a-header-value.kav) | nest | positive | inside a method call |
| n/a | chain | | covered by nest and by `verify`'s chain |
| n/a | places | | pure, no capability |
| [edges-too-large-to-verify](edges-too-large-to-verify.kav) | edges | positive, failure | 800 roles: signed, then refused by `verify` |
| [misuse-without-try](misuse-without-try.kav) | misuse | negative | the error left unhandled |
| [misuse-arguments-swapped](misuse-arguments-swapped.kav) | misuse | negative | key and claims swapped |
| [fails-keys-that-only-check.cases.toml](fails-keys-that-only-check.cases.toml) | fails | failure, 4 rows | EdDSA and ES256 public keys, RS256 and PS256 keys |
| n/a | attack | | signing enforces no check on input; the attacks are `verify`'s |
| n/a | recipes | | `client.internal_token` is the recipe, under `client/` |
| n/a | stages | | no `require` |
