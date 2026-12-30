# auth.jwt.es256_key

`jwt.es256_key(kid: String, secret signing: Bytes) -> Key ! CryptoError`: an ES256 key (ECDSA on P-256 with SHA-256) that signs and checks, from a P-256 secret key (`crypto.p256_secret()`). Documented in [the auth README](../../../../packages/auth/README.md#signed-tokens-authjwt) and [packages/auth/src/jwt.kav](../../../../packages/auth/src/jwt.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-new-key](basic-a-new-key.kav) | basic | positive | made, signs, checks |
| n/a | forms | | one function form |
| n/a | layout | | made by the tool from other cases |
| [inputs-public-half-handed-on](inputs-public-half-handed-on.kav) | inputs | positive | its public half, as another service's checking key |
| n/a | types | | takes `String` and `Bytes`, gives `Key` |
| [nest-in-a-key-list](nest-in-a-key-list.kav) | nest | positive | inside a list literal |
| n/a | chain | | covered by nest |
| n/a | places | | pure, no capability |
| [edges-a-65-byte-public-point](edges-a-65-byte-public-point.kav) | edges | positive | the uncompressed point |
| [misuse-without-try](misuse-without-try.kav) | misuse | negative | the error left unhandled |
| [fails-an-ed25519-secret](fails-an-ed25519-secret.kav) | fails | failure | `BadKey` for a key of another kind |
| n/a | attack | | makes a key; the attacks are `verify`'s |
| n/a | recipes | | covered by `verify` and `oidc.check_id_token` |
| n/a | stages | | no `require` |
