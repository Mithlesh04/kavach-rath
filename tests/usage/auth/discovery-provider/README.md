# auth.discovery.Provider

`discovery.Provider { issuer, authorization_endpoint, token_endpoint, jwks_uri: String }`: what a sign-in needs to know about a provider. `read_provider` makes one from a discovery document, and checks it; a literal is not checked. Documented in [packages/auth/src/discovery.kav](../../../../packages/auth/src/discovery.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-four-settings](basic-four-settings.kav) | basic | positive | from `read_provider` |
| [forms-a-literal-from-settings](forms-a-literal-from-settings.kav) | forms | positive | a literal on several lines |
| n/a | layout | | made by the tool from other cases |
| [edges-a-literal-is-not-checked](edges-a-literal-is-not-checked.kav) | edges | positive | a plain-http literal is made |
| [misuse-jwks-left-out](misuse-jwks-left-out.kav) | misuse | negative | a field left out |
