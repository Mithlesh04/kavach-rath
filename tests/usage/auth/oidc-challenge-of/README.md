# auth.oidc.challenge_of

`oidc.challenge_of(verifier: String) -> String`: the PKCE challenge (RFC 7636, `S256`) for `verifier`: base64url of its SHA-256, without padding. Checked against RFC 7636's test vector. Documented in [the auth README](../../../../packages/auth/README.md#single-sign-on-authoidc-authjwk) and [packages/auth/src/oidc.kav](../../../../packages/auth/src/oidc.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-rfc-7636-vector](basic-rfc-7636-vector.kav) | basic | positive | the RFC's vector |
| n/a | forms | | one function form |
| n/a | layout | | made by the tool from other cases |
| [inputs-the-verifier-of-a-sign-in](inputs-the-verifier-of-a-sign-in.kav) | inputs | positive | a `SignIn`'s verifier |
| n/a | types | | takes and gives `String` |
| [nest-in-a-comparison](nest-in-a-comparison.kav) | nest | positive | inside `==` |
| n/a | chain | | covered by nest |
| n/a | places | | pure, no capability |
| [edges-empty-and-long-verifiers.cases.toml](edges-empty-and-long-verifiers.cases.toml) | edges | positive, 2 rows | empty; 43 characters |
| [misuse-bytes-for-the-verifier](misuse-bytes-for-the-verifier.kav) | misuse | negative | `Bytes` instead of text |
| n/a | fails | | never fails |
| n/a | attack | | the provider checks the challenge; a stolen code without the verifier is the provider's to refuse |
| n/a | recipes | | the sign-in recipe is under `oidc-check-id-token` |
| n/a | stages | | no `require` |
