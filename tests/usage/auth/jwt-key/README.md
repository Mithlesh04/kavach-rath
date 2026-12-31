# auth.jwt.Key

`jwt.Key`: a key with its id: `kid: String`, `alg: Algorithm`, `checking: Bytes` (the public key; for RSA the modulus), `exponent: Bytes` (RSA only, default empty), and the private secret `signing`, empty for a key that only checks. Only the `jwt` module makes one, through `ed25519_key`, `es256_key`, `public_key`, `rsa_key` and `hs256_key`. Documented in [the auth README](../../../../packages/auth/README.md#signed-tokens-authjwt) and [packages/auth/src/jwt.kav](../../../../packages/auth/src/jwt.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-fields-of-a-key](basic-fields-of-a-key.kav) | basic | positive | its public fields |
| [forms-every-maker.cases.toml](forms-every-maker.cases.toml) | forms | positive, 7 rows | each function that makes a key, each algorithm |
| n/a | layout | | made by the tool from other cases |
| [edges-same-kid-in-two-algorithms](edges-same-kid-in-two-algorithms.kav) | edges | failure | one kid, two algorithms |
| [edges-printed-and-changed](edges-printed-and-changed.kav) | edges | positive | printed with `<secret>`; `with` on its `pub` fields |
| [misuse-a-key-literal](misuse-a-key-literal.kav) | misuse | negative | `jwt.Key(...)` outside its module |
| [misuse-signing-read-from-outside](misuse-signing-read-from-outside.kav) | misuse | negative | `signing` is private |
| n/a | attack | | an HS256 key's secret never shows: `jwt-hs256-key/attack-the-secret-never-shows` |
