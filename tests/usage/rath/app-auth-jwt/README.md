# rath.App.auth_jwt

`app.auth_jwt(keys: [Key], issuer: String, audience: String) -> App<S>` signs requests in with bearer JWTs (package `auth`) signed by one of `keys`, from `issuer`, for `audience`. The token's `sub` becomes `ctx.user.id` and its `roles` the user's roles; the algorithm comes from the key, and expiry, issuer and audience are always checked. It `require`s a key, an issuer and an audience. Documented in [guide 5](../../../../docs/guide/05-security.md#signed-tokens-in-one-line), the [rath README](../../../../packages/rath/README.md) and the [auth README](../../../../packages/auth/README.md).

Tokens in these cases expire in 2100 (`exp: 4_102_444_800`) or expired in 2001, so no case depends on the day it runs.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-signed-token](basic-signed-token.kav) | basic | positive | A token signed by the app's key: `sub` is the user |
| n/a | forms | | a method with one form |
| [inputs-second-of-two-keys](inputs-second-of-two-keys.kav) | inputs | positive | Tokens signed by either of two keys (rotation) |
| [nest-key-made-in-place](nest-key-made-in-place.kav) | nest | positive | The key list made with `try` inside the call |
| [mix-roles-from-token.cases.toml](mix-roles-from-token.cases.toml) | mix | positive, 5 rows | The token's roles against a route's `roles` |
| [edges-token-without-roles](edges-token-without-roles.kav) | edges | positive | No roles in the token: an empty list |
| [misuse-one-key-not-a-list](misuse-one-key-not-a-list.kav) | misuse | negative | One key where a list goes |
| [misuse-key-without-catch](misuse-key-without-catch.kav) | misuse | negative | A key made in place without `try` |
| [fails-empty-setting.cases.toml](fails-empty-setting.cases.toml) | fails | failure, 3 rows | No keys, an empty issuer or audience: the `require` panics |
| [attack-token-tricks.cases.toml](attack-token-tricks.cases.toml) | attack | failure, 6 rows | Expired, another audience or issuer, a stranger's key, a changed token, no JWT: 401 |
| n/a | places | | no capability; called where the app is built |
| n/a | stages | | its `require` compares no parameter with a number, so 7.7 never makes it a compile error; `fails` shows the panic |
