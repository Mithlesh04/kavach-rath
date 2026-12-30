# auth.discovery.secure_url

`discovery.secure_url(address: String) -> Bool`: whether `address` is https, or plain http to this machine (`localhost`, `127.0.0.1`, for tests and development). `oidc.start` requires it of the authorize endpoint and `read_provider` of every endpoint. Documented in [the auth README](../../../../packages/auth/README.md#single-sign-on-authoidc-authjwk) and [packages/auth/src/discovery.kav](../../../../packages/auth/src/discovery.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-https](basic-https.kav) | basic | positive | https and plain http |
| n/a | forms | | one function form |
| n/a | layout | | made by the tool from other cases |
| n/a | inputs | | one text; every kind of address is an edges row |
| n/a | types | | takes `String`, gives `Bool` |
| [nest-filter-endpoints](nest-filter-endpoints.kav) | nest | positive | inside `filter` |
| n/a | chain | | gives a `Bool`; covered by nest |
| n/a | places | | pure, no capability |
| [edges-addresses.cases.toml](edges-addresses.cases.toml) | edges | positive, 11 rows | https, local addresses, lookalikes, no scheme, empty |
| [misuse-a-list-of-addresses](misuse-a-list-of-addresses.kav) | misuse | negative | a list instead of one address |
| n/a | fails | | never fails |
| [attack-lookalike-hosts](attack-lookalike-hosts.kav) | attack | positive | hosts that begin like `localhost` or `127.0.0.1` |
| n/a | recipes | | used by `read_provider` and `oidc.start` |
| n/a | stages | | no `require` |
