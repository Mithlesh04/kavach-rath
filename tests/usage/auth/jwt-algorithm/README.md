# auth.jwt.Algorithm

`jwt.Algorithm = EdDSA | ES256 | HS256 | RS256 | PS256`: how a token is signed. EdDSA (Ed25519, recommended), ES256 (P-256) and HS256 (one service signing and checking) sign and check; RS256 and PS256 only check, as identity providers sign with RSA. A key's algorithm decides how its tokens are checked, never the token's header. Documented in [the auth README](../../../../packages/auth/README.md#signed-tokens-authjwt) and [packages/auth/src/jwt.kav](../../../../packages/auth/src/jwt.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-keys-algorithm](basic-a-keys-algorithm.kav) | basic | positive | compared with `==` |
| [forms-every-variant-in-a-match](forms-every-variant-in-a-match.kav) | forms | positive | every variant, through the module name and through `use` |
| n/a | layout | | made by the tool from other cases |
| [edges-two-rsa-algorithms-differ](edges-two-rsa-algorithms-differ.kav) | edges | positive | RS256 and PS256 |
| [misuse-variant-without-its-type](misuse-variant-without-its-type.kav) | misuse | negative | `EdDSA` alone |
| [misuse-match-misses-one](misuse-match-misses-one.kav) | misuse | negative | a `match` without `PS256` |

Each variant, as a key: `jwt-key/forms-every-maker.cases.toml`. The algorithm a token's header names against the key's: `jwt-verify/attack-forged-headers.cases.toml`.
