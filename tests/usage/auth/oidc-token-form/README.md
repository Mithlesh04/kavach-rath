# auth.oidc.token_form

`oidc.token_form(code: String, redirect_uri: String, client_id: String, verifier: String) -> String`: the form-encoded body of the token request that exchanges `code`, with `grant_type=authorization_code` and the PKCE `code_verifier`; each value percent-encoded with `url.encode`. Documented in [the auth README](../../../../packages/auth/README.md#single-sign-on-authoidc-authjwk) and [packages/auth/src/oidc.kav](../../../../packages/auth/src/oidc.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-the-exchange-body](basic-the-exchange-body.kav) | basic | positive | the start and every field |
| n/a | forms | | one function form |
| n/a | layout | | made by the tool from other cases |
| [inputs-from-a-sign-in](inputs-from-a-sign-in.kav) | inputs | positive | a `SignIn`'s verifier |
| n/a | types | | takes and gives `String` |
| n/a | nest | | covered by chain |
| [chain-split-and-count](chain-split-and-count.kav) | chain | positive | `split`, then `len` |
| n/a | places | | pure, no capability |
| [edges-empty-code](edges-empty-code.kav) | edges | positive | `code=` |
| [misuse-verifier-left-out](misuse-verifier-left-out.kav) | misuse | negative | an argument left out |
| n/a | fails | | never fails |
| [attack-a-code-that-adds-fields](attack-a-code-that-adds-fields.kav) | attack | positive | `&` and `=` in the code are encoded |
| n/a | recipes | | the sign-in recipe is under `oidc-check-id-token` |
| n/a | stages | | no `require` |
