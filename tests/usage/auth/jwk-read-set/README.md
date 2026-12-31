# auth.jwk.read_set

`jwk.read_set(text: String) -> KeySet ! JwkError`: the keys of a JWK Set document (a provider's `jwks_uri`) that can check tokens. RSA (RS256, PS256; no `alg` means RS256), EC P-256 and Ed25519 keys are read; others are skipped and named in `skipped`, such as RSA keys under 2048 bits and keys not for signatures. Every key read only checks. Documented in [the auth README](../../../../packages/auth/README.md#single-sign-on-authoidc-authjwk) and [packages/auth/src/jwk.kav](../../../../packages/auth/src/jwk.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-providers-rsa-set](basic-a-providers-rsa-set.kav) | basic | positive | two RSA keys taken, a small one named |
| n/a | forms | | one function form |
| n/a | layout | | made by the tool from other cases |
| [inputs-every-key-kind.cases.toml](inputs-every-key-kind.cases.toml) | inputs | positive, 5 rows | RS256, PS256, RSA without `alg`, P-256, Ed25519 |
| n/a | types | | takes `String`, gives `KeySet` |
| n/a | nest | | covered by chain |
| [chain-kids-of-the-set](chain-kids-of-the-set.kav) | chain | positive | `.keys.map(…).join(…)` |
| n/a | places | | pure, no capability |
| [edges-skipped-keys.cases.toml](edges-skipped-keys.cases.toml) | edges | positive, 9 rows | an encryption key, a short Ed25519 key, a tiny RSA key, keys missing x, y, n or e, a short point, another curve |
| [edges-keys-only-check](edges-keys-only-check.kav) | edges | failure | a key read can't sign |
| [misuse-the-set-for-the-keys](misuse-the-set-for-the-keys.kav) | misuse | negative | a `KeySet` where `[Key]` goes |
| [misuse-without-try](misuse-without-try.kav) | misuse | negative | the error left unhandled |
| [fails-unusable-documents.cases.toml](fails-unusable-documents.cases.toml) | fails | failure, 3 rows | not JSON, no keys, no usable key |
| [attack-token-from-a-small-key](attack-token-from-a-small-key.kav) | attack | positive | a 1024-bit key's token |
| [attack-encryption-key-used-to-sign](attack-encryption-key-used-to-sign.kav) | attack | positive | a token signed with an `enc` key |
| [attack-header-names-the-other-key](attack-header-names-the-other-key.kav) | attack | positive | an RS256 token renamed to the PS256 key |
| n/a | recipes | | `oidc.check_id_token` with a provider's set is the recipe |
| n/a | stages | | no `require` |
