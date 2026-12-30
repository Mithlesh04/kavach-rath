# auth.discovery.well_known

`discovery.well_known(issuer: String) -> String`: where `issuer` publishes its settings, `<issuer>/.well-known/openid-configuration`, with one `/` whether the issuer ends with one or not. Documented in [the auth README](../../../../packages/auth/README.md#single-sign-on-authoidc-authjwk) and [packages/auth/src/discovery.kav](../../../../packages/auth/src/discovery.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-googles-address](basic-googles-address.kav) | basic | positive | the contract's example |
| n/a | forms | | one function form |
| n/a | layout | | made by the tool from other cases |
| [inputs-issuers.cases.toml](inputs-issuers.cases.toml) | inputs | positive, 3 rows | a host, a path with and without its slash |
| n/a | types | | takes and gives `String` |
| [nest-in-a-fetch-plan](nest-in-a-fetch-plan.kav) | nest | positive | inside an interpolation |
| n/a | chain | | covered by nest |
| n/a | places | | pure, no capability |
| [edges-a-trailing-slash](edges-a-trailing-slash.kav) | edges | positive | with and without |
| [misuse-a-provider-for-the-issuer](misuse-a-provider-for-the-issuer.kav) | misuse | negative | a `Provider` instead of text |
| n/a | fails | | never fails |
| n/a | attack | | gives an address; the document's checks are `read_provider`'s |
| n/a | recipes | | `rath.sso.connect` is the recipe, under `rath/` |
| n/a | stages | | no `require` |
