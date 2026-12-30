# rath.sso.Connected

`sso.Connected { provider: Provider, keys: Keys }` is an identity provider ready for sign-ins: its settings from discovery and its signing keys, shared by every task and core. `sso.connect(issuer, now_ms)` makes one at start; `app.auth_oidc(idp, …)` takes it. Documented in [sso.kav](../../../../packages/rath/src/sso.kav) and [decision 0011](../../../../docs/decisions/0011-single-sign-on-in-the-framework.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-what-it-holds](basic-what-it-holds.kav) | basic | positive | Its provider and keys (Needs: net) |
| n/a | forms | | Only `sso.connect` makes one: a `Keys` can't be made by hand |
| n/a | layout | | Made by the tool from other cases |
| n/a | edges | | Its parts' edges are in [sso-keys-refresh](../sso-keys-refresh/README.md) and [sso-connect](../sso-connect/README.md) |
| [misuse-made-without-keys](misuse-made-without-keys.kav) | misuse | negative | Made by hand without keys |
| n/a | attack | | Its attacks are on [sso-connect](../sso-connect/README.md) and [sso-verified](../sso-verified/README.md) |
