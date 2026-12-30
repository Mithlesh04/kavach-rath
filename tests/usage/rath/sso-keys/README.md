# rath.sso.Keys

`sso.Keys` is a provider's signing keys, kept in memory (`Shared`), shared by every task and core, and fetched again at most once a minute, only when a token names a key the set doesn't have. Its methods: [`current()`](../sso-keys-current/README.md) and [`refresh(now_ms)`](../sso-keys-refresh/README.md). `sso.connect` makes one, in `Connected.keys`. Documented in [sso.kav](../../../../packages/rath/src/sso.kav) and [decision 0011](../../../../docs/decisions/0011-single-sign-on-in-the-framework.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-providers-keys](basic-a-providers-keys.kav) | basic | positive | Held from `connect` (Needs: net) |
| n/a | forms | | Only `sso.connect` makes one |
| n/a | layout | | Made by the tool from other cases |
| [edges-read-from-another-task](edges-read-from-another-task.kav) | edges | positive | Shared with a spawned task |
| [misuse-made-by-hand](misuse-made-by-hand.kav) | misuse | negative | Its private fields |
| n/a | attack | | Rotation abuse is in [sso-verified](../sso-verified/README.md) and [sso-keys-refresh](../sso-keys-refresh/README.md) |
