# auth.jwt.verify

`jwt.verify(token: String, keys: [Key], check: Check) -> Claims ! JwtError`: the claims of `token` when one of `keys` signed it and it satisfies `check`. The token's `kid` picks the key, so several keys allow rotation. The algorithm comes from the key, never the token; keys named in the token (`jku`, `jwk`, `x5u`, `x5c`) and `crit` are refused; expiry, start, issuer and audience are always checked, with 30 seconds of leeway; tokens over 8,192 characters are refused before any work; no error carries the token or its claims. The claims' `signed_by` is the id of the key that checked the token. Documented in [the auth README](../../../../packages/auth/README.md#signed-tokens-authjwt), [guide 5](../../../../docs/guide/05-security.md#signed-tokens-in-one-line) and [packages/auth/src/jwt.kav](../../../../packages/auth/src/jwt.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-signed-token](basic-a-signed-token.kav) | basic | positive | the claims and the key's id come back |
| [basic-claim-states.matrix.toml](basic-claim-states.matrix.toml) | basic | positive, failure; matrix | algorithm × one or two audiences × good, expired, not yet, other issuer, other audience |
| n/a | forms | | one function form; its arguments are positional or named like any call |
| n/a | layout | | made by the tool from other cases |
| [inputs-key-rotation](inputs-key-rotation.kav) | inputs | positive | an old and a new key; the kid picks one |
| [inputs-rsa-tokens-from-a-provider](inputs-rsa-tokens-from-a-provider.kav) | inputs | positive | RS256 and PS256 tokens from another implementation, keys from `jwk.read_set` |
| [inputs-email-verified.cases.toml](inputs-email-verified.cases.toml) | inputs | positive, 5 rows | `email` is kept only when `email_verified` is `true` or `"true"` |
| n/a | types | | takes and gives the package's own types, covered by every case |
| n/a | nest | | covered by chain |
| [chain-verify-then-roles](chain-verify-then-roles.kav) | chain | positive | the claims' roles, checked in one chain |
| n/a | places | | pure, no capability: the same in every place |
| [edges-time.cases.toml](edges-time.cases.toml) | edges | positive, failure; 11 rows | `exp` and `nbf` at the leeway's edge, leeway 0, 30 and 300 |
| [edges-token-size.cases.toml](edges-token-size.cases.toml) | edges | failure, 4 rows | 8,191, 8,192, 8,193 and 9,000 characters |
| [edges-malformed.cases.toml](edges-malformed.cases.toml) | edges | failure, 6 rows | empty, two or four parts, a header that isn't base64url, JSON or an object |
| [edges-no-keys](edges-no-keys.kav) | edges | failure | an empty key list |
| [edges-a-token-without-kid](edges-a-token-without-kid.kav) | edges | positive | no `kid`: one key checks it, several refuse it |
| [misuse-without-try](misuse-without-try.kav) | misuse | negative | the error left unhandled |
| [misuse-one-key-not-a-list](misuse-one-key-not-a-list.kav) | misuse | negative | a `Key` where `[Key]` goes |
| [misuse-check-without-audience](misuse-check-without-audience.kav) | misuse | negative | a `Check` without its audience |
| [misuse-the-size-limit-is-not-offered](misuse-the-size-limit-is-not-offered.kav) | misuse | negative | `jwt.max_len` is `pub`, not `pub(out)` |
| n/a | fails | | every refusal is an error value: in the matrix, edges and attack cases |
| [attack-forged-headers.cases.toml](attack-forged-headers.cases.toml) | attack | positive, 12 rows | `alg: none`, another algorithm, `jku`, `jwk`, `x5u`, `x5c`, `crit`, an unknown kid |
| [attack-algorithm-confusion](attack-algorithm-confusion.kav) | attack | positive | HS256 signed with the public key |
| [attack-changed-claims.matrix.toml](attack-changed-claims.matrix.toml) | attack | positive; matrix, full | algorithm × claims changed under the old signature |
| [attack-another-signer-same-kid](attack-another-signer-same-kid.kav) | attack | positive | another key claiming the trusted kid |
| [attack-signature-stripped](attack-signature-stripped.kav) | attack | positive | the signature cut off |
| [attack-signed-by-from-the-token](attack-signed-by-from-the-token.kav) | attack | positive | a `signed_by` claim is ignored |
| [attack-errors-carry-no-token](attack-errors-carry-no-token.kav) | attack | positive | the error's text holds neither the token nor its claims |
| n/a | recipes | | the recipes are `rath.App.auth_jwt`'s, under `rath/` |
| n/a | stages | | no `require` on numbers: `Check`'s invariants are under `jwt-check` |
