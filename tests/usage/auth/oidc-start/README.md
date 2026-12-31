# auth.oidc.start

`oidc.start(authorize_endpoint: String, client_id: String, redirect_uri: String, scope: String = "openid email") -> SignIn`: a new sign-in, with a random state, nonce and PKCE verifier, and the URL of the provider's authorize endpoint that starts it (code flow, `S256`). `require discovery.secure_url(authorize_endpoint)`: https, or plain http to this machine. Documented in [the auth README](../../../../packages/auth/README.md#single-sign-on-authoidc-authjwk), [decision 0011](../../../../docs/decisions/0011-single-sign-on-in-the-framework.md) and [packages/auth/src/oidc.kav](../../../../packages/auth/src/oidc.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-the-sign-in-url](basic-the-sign-in-url.kav) | basic | positive | the URL, the state, nonce and verifier |
| n/a | forms | | named arguments: a row of `inputs-names-and-scope` |
| n/a | layout | | made by the tool from other cases |
| [inputs-names-and-scope.cases.toml](inputs-names-and-scope.cases.toml) | inputs | positive, 5 rows | default and given scope, redirect, client id, named arguments |
| n/a | types | | takes `String`s, gives `SignIn` |
| n/a | nest | | covered by chain |
| [chain-challenge-of-its-verifier](chain-challenge-of-its-verifier.kav) | chain | positive | `challenge_of(s.verifier)` |
| n/a | places | | no capability: random values need none (kavach 14.19) |
| [edges-every-sign-in-differs](edges-every-sign-in-differs.kav) | edges | positive | two sign-ins |
| [edges-local-endpoints.cases.toml](edges-local-endpoints.cases.toml) | edges | positive, 4 rows | https, `localhost` and `127.0.0.1` |
| [edges-an-endpoint-with-a-query](edges-an-endpoint-with-a-query.kav) | edges | positive | the endpoint's own query kept, `&` after it |
| [misuse-endpoints-not-secure.cases.toml](misuse-endpoints-not-secure.cases.toml) | misuse | failure, 3 rows | plain http, a lookalike host, no scheme: the `require` panics |
| [misuse-redirect-left-out](misuse-redirect-left-out.kav) | misuse | negative | an argument left out |
| n/a | fails | | never fails |
| n/a | attack | | an insecure endpoint is a broken `require` (misuse); the state's attacks are `oidc-same-state`'s |
| n/a | recipes | | the sign-in recipe is under `oidc-check-id-token` |
| n/a | stages | | its `require` calls a function: always checked while running (kavach 7.7) |
