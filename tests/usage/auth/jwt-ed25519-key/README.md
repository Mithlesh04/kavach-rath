# auth.jwt.ed25519_key

`jwt.ed25519_key(kid: String, secret signing: Bytes) -> Key ! CryptoError`: an EdDSA key that signs and checks, from an Ed25519 secret key (`crypto.ed25519_secret()`), with its public half in `checking`. The recommended algorithm for a service's own tokens. Documented in [the auth README](../../../../packages/auth/README.md#signed-tokens-authjwt) and [packages/auth/src/jwt.kav](../../../../packages/auth/src/jwt.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-new-key](basic-a-new-key.kav) | basic | positive | kid, algorithm, 32-byte public half |
| n/a | forms | | one function form |
| n/a | layout | | made by the tool from other cases |
| [inputs-the-same-secret-twice](inputs-the-same-secret-twice.kav) | inputs | positive | a secret in a variable, used twice |
| [inputs-a-seed-from-settings](inputs-a-seed-from-settings.kav) | inputs | positive | a seed decoded from base64, inside a `try` |
| n/a | types | | takes `String` and `Bytes`, gives `Key` |
| [nest-the-public-half](nest-the-public-half.kav) | nest | positive | inside `public_key`'s arguments |
| n/a | chain | | covered by nest |
| n/a | places | | pure, no capability |
| [edges-an-empty-kid](edges-an-empty-kid.kav) | edges | positive | `kid: ""` |
| [misuse-without-try](misuse-without-try.kav) | misuse | negative | the error left unhandled |
| [misuse-text-for-the-secret](misuse-text-for-the-secret.kav) | misuse | negative | a `String` secret |
| [fails-no-secret-bytes](fails-no-secret-bytes.kav) | fails | failure | `BadKey` for no bytes |
| n/a | attack | | makes a key; the attacks are `verify`'s |
| n/a | recipes | | `client.internal_token` is the recipe |
| n/a | stages | | no `require` |
