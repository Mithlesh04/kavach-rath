# auth.discovery.read_provider

`discovery.read_provider(text: String, issuer: String) -> Provider ! DiscoveryError`: the provider a discovery document (fetched from `well_known(issuer)`) describes, when its issuer is the one asked for, character for character (against mix-up attacks), its endpoints are https (or `http://localhost`), and it offers the code flow, and PKCE with S256 when it lists the methods it takes. Pure: the caller fetches the document. Documented in [the auth README](../../../../packages/auth/README.md#single-sign-on-authoidc-authjwk), [decision 0011](../../../../docs/decisions/0011-single-sign-on-in-the-framework.md) and [packages/auth/src/discovery.kav](../../../../packages/auth/src/discovery.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-providers-document](basic-a-providers-document.kav) | basic | positive | the four values |
| n/a | forms | | one function form |
| n/a | layout | | made by the tool from other cases |
| [inputs-optional-lists.cases.toml](inputs-optional-lists.cases.toml) | inputs | positive, 5 rows | with and without the lists it checks; fields it ignores |
| n/a | types | | takes `String`s, gives `Provider` |
| n/a | nest | | covered by chain |
| [chain-the-keys-address](chain-the-keys-address.kav) | chain | positive | `.jwks_uri` of the result |
| n/a | places | | pure, no capability |
| [edges-local-provider](edges-local-provider.kav) | edges | positive | plain http to `localhost` |
| [misuse-without-try](misuse-without-try.kav) | misuse | negative | the error left unhandled |
| [misuse-issuer-left-out](misuse-issuer-left-out.kav) | misuse | negative | no issuer to compare with |
| [fails-documents-missing-parts.cases.toml](fails-documents-missing-parts.cases.toml) | fails | failure, 5 rows | not JSON, a list, a field missing |
| [attack-documents-refused.cases.toml](attack-documents-refused.cases.toml) | attack | positive, 7 rows | another issuer, a slash or capitals added, plain http, no code flow, no S256 |
| n/a | recipes | | `rath.sso.connect` is the recipe, under `rath/` |
| n/a | stages | | no `require` |
