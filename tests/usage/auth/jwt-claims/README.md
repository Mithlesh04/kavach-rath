# auth.jwt.Claims

`jwt.Claims`: what a token says. `sub`, `iss`, `aud: [String]` and `exp` are required; `iat`, `nbf` (0), `jti`, `nonce`, `email`, `signed_by` (`""`), `roles` (`[]`) and `email_verified` (`false`) have defaults. Times are seconds since 1970. `verify` keeps `email` only when the token says the provider verified it, and sets `signed_by` to the id of the key that checked the token. Documented in [packages/auth/src/jwt.kav](../../../../packages/auth/src/jwt.kav) and [guide 5](../../../../docs/guide/05-security.md#single-sign-on).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-required-and-defaults](basic-required-and-defaults.kav) | basic | positive | the four required fields and every default |
| [forms-every-field-named](forms-every-field-named.kav) | forms | positive | every field, on several lines, through `sign` and `verify` |
| [forms-with-from-a-base](forms-with-from-a-base.kav) | forms | positive | `with` |
| n/a | layout | | made by the tool from other cases |
| [edges-signed-by-is-set-by-verify](edges-signed-by-is-set-by-verify.kav) | edges | positive | `signed_by` given when signing is replaced |
| [edges-unverified-email-dropped](edges-unverified-email-dropped.kav) | edges | positive | an email without `email_verified` |
| [misuse-no-expiry](misuse-no-expiry.kav) | misuse | negative | `exp` left out |
| [misuse-one-audience-as-text](misuse-one-audience-as-text.kav) | misuse | negative | `aud` as text |
