# auth.oidc.OidcError

`oidc.OidcError = Token(error: JwtError) | WrongNonce`: why an ID token is refused: a bad token, with the `JwtError` that refused it, or one not made for this sign-in. Documented in [packages/auth/src/oidc.kav](../../../../packages/auth/src/oidc.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-match-why](basic-match-why.kav) | basic | positive | `WrongNonce` from `check_id_token` |
| [forms-both-variants](forms-both-variants.kav) | forms | positive | made directly, printed |
| n/a | layout | | made by the tool from other cases |
| [edges-the-wrapped-error](edges-the-wrapped-error.kav) | edges | positive | a nested pattern |
| [misuse-match-misses-one](misuse-match-misses-one.kav) | misuse | negative | a `match` without `WrongNonce` |
