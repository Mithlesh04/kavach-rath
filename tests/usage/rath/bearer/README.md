# rath.bearer

`rath.bearer(r: Request) -> secret String?` gives the token of an `authorization: Bearer <token>` header, for an app's `auth` function, as a secret that can't be printed or logged without `reveal` ([decision 0015](../../../../docs/decisions/0015-production-defaults.md)); `none` when there is no such header, another scheme, or nothing after `Bearer `. Contract examples are `secure.bearer`'s, which it calls ([src/secure.kav](../../../../packages/rath/src/secure.kav)); documented in [guide 5](../../../../docs/guide/05-security.md#sign-in) and the [rath README](../../../../packages/rath/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-token](basic-token.kav) | basic | positive | `Bearer abc` gives `abc` |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 2 rows | The `token` values `good` and `unknown`: the token is given back, whether or not anyone knows it |
| [nest-in-a-sign-in-check](nest-in-a-sign-in-check.kav) | nest | positive | With `?? fail AuthError.Missing` in an `auth` function: 401 with `Bearer`, then 200 |
| n/a | chain | | It gives an optional; [request/chain-header-of-token](../request/chain-header-of-token.kav) chains into it |
| [edges-no-token.cases.toml](edges-no-token.cases.toml) | edges | positive, 3 rows | The `token` values `none`, `wrong-scheme` and `empty-bearer` (values.toml) give `none` |
| [edges-no-header](edges-no-header.kav) | edges | positive | No `authorization` header: `none` |
| [misuse-optional-as-text](misuse-optional-as-text.kav) | misuse | negative | Kept as `String` without `??` |
| [misuse-header-text](misuse-header-text.kav) | misuse | negative | The header's text where the request goes |
| [misuse-printed-without-reveal](misuse-printed-without-reveal.kav) | misuse | negative | Printed without `reveal` |
| n/a | fails | | It can't fail: no token is `none` |
| n/a | attack | | It reads a header; refusing a bad token is the `auth` function's, shown in [app-auth](../app-auth/README.md) |
