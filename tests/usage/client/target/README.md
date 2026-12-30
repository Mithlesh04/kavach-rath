# client.Target

`client.Target { address: String, tls: Bool = true, roots: String = "", cert: String = "", secret key: String = "", secret token: String = "" }`: where a service is and how to reach it. `roots` is the company's certificate authority (PEM); `cert` and `key` the caller's own certificate, for mutual TLS; `token` a bearer token, such as an internal one, sent only to the service it is for. `tls: false` only for a local test. Documented in [the client README](../../../../packages/client/README.md), [guide 7](../../../../docs/guide/07-services.md) and [decision 0006](../../../../docs/decisions/0006-services-talk-over-mutual-tls.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-an-address-and-defaults](basic-an-address-and-defaults.kav) | basic | positive | the defaults |
| [forms-three-setups.cases.toml](forms-three-setups.cases.toml) | forms | positive, 3 rows | a local test, TLS, mutual TLS with a token |
| n/a | layout | | made by the tool from other cases |
| [edges-the-token-is-secret](edges-the-token-is-secret.kav) | edges | positive | `reveal` where it is sent |
| [misuse-printing-the-token](misuse-printing-the-token.kav) | misuse | negative | a secret printed |
| [misuse-no-address](misuse-no-address.kav) | misuse | negative | the address left out |
| [attack-printed-without-its-secrets](attack-printed-without-its-secrets.kav) | attack | positive | the record printed whole |
