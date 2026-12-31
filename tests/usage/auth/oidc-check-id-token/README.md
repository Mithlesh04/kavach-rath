# auth.oidc.check_id_token

`oidc.check_id_token(token: String, keys: [Key], issuer: String, client_id: String, nonce: String, now: Int) -> Claims ! OidcError`: the claims of an ID token from `issuer` for `client_id`, signed by one of `keys` (from `jwk.read_set`), made for this sign-in's `nonce`. `require not issuer.is_empty() and not client_id.is_empty()`. A bad token is `Token(error: JwtError)`; one made for another sign-in is `WrongNonce`. `email` is kept only when the provider verified it. Documented in [the auth README](../../../../packages/auth/README.md#single-sign-on-authoidc-authjwk), [guide 5](../../../../docs/guide/05-security.md#single-sign-on), [decision 0011](../../../../docs/decisions/0011-single-sign-on-in-the-framework.md) and [packages/auth/src/oidc.kav](../../../../packages/auth/src/oidc.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-providers-id-token](basic-a-providers-id-token.kav) | basic | positive | keys from the provider's set |
| n/a | forms | | one function form |
| n/a | layout | | made by the tool from other cases |
| n/a | inputs | | covered by basic (a key set) and the attack rows (each argument changed) |
| n/a | types | | takes the package's own types |
| n/a | nest | | covered by chain |
| [chain-the-subject](chain-the-subject.kav) | chain | positive | `.sub.len()` |
| n/a | places | | pure, no capability |
| [edges-unverified-email](edges-unverified-email.kav) | edges | positive | `email_verified: false` |
| [edges-an-empty-expected-nonce](edges-an-empty-expected-nonce.kav) | edges | positive | an empty expected nonce: `WrongNonce` |
| [misuse-empty-client-id](misuse-empty-client-id.kav) | misuse | failure | the `require` panics |
| [misuse-without-try](misuse-without-try.kav) | misuse | negative | the error left unhandled |
| n/a | fails | | every refusal is an attack row |
| [attack-tokens-not-for-this-sign-in.cases.toml](attack-tokens-not-for-this-sign-in.cases.toml) | attack | positive, 6 rows | another sign-in, no nonce, another client, another issuer, expired, another key |
| [recipes-a-whole-sign-in](recipes-a-whole-sign-in.kav) | recipes | positive | start to claims, with a sealed cookie |
| n/a | stages | | its `require` checks text: always checked while running (kavach 7.7) |
