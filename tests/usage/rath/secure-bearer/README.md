# rath.secure.bearer

`secure.bearer(r: Request) -> String?` gives the token of an `authorization: Bearer <token>` header, or `none`. `rath.bearer` (in `lib.kav`, covered with the rest of the package) calls it; an app's `auth` function uses it to find who is asking. Documented in [secure.kav](../../../../packages/rath/src/secure.kav) and [guide 5](../../../../docs/guide/05-security.md#sign-in).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-read-a-token](basic-read-a-token.kav) | basic | positive | The token of a Bearer header |
| n/a | forms | | A function: one way to call it |
| n/a | layout | | Made by the tool from other cases |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 5 rows | Good, unknown, `Basic`, empty Bearer and empty headers |
| [inputs-request-from-rath](inputs-request-from-rath.kav) | inputs | positive | A request made by `rath.request(token:)` |
| n/a | types | | Takes only `Request`, gives `String?` |
| [nest-in-if-let](nest-in-if-let.kav) | nest | positive | Inside `if let` |
| [chain-default-then-length](chain-default-then-length.kav) | chain | positive | `??` then `.len()` |
| n/a | places | | Pure: no capability, so no place differs |
| [mix-cross-site-post-with-a-token](mix-cross-site-post-with-a-token.kav) | mix | positive | Bearer sign-in isn't refused cross-site (decision 0007) |
| [edges-no-header](edges-no-header.kav) | edges | positive | No header at all |
| [edges-two-headers-first-wins](edges-two-headers-first-wins.kav) | edges | positive | Two headers: the first counts |
| [misuse-header-text-for-a-request](misuse-header-text-for-a-request.kav) | misuse | negative | The header's text instead of a request |
| [misuse-token-used-as-text](misuse-token-used-as-text.kav) | misuse | negative | The optional result kept as `String` |
| n/a | fails | | It never fails: no token is `none` |
| [attack-refused-tokens.cases.toml](attack-refused-tokens.cases.toml) | attack | positive, 7 rows | Missing, unknown, `Basic`, doubled and injected tokens get 401 with `www-authenticate: Bearer`, never echoed |
| [recipes-an-auth-function](recipes-an-auth-function.kav) | recipes | positive | An app's `auth` function built on it |
| n/a | stages | | No contract and no compile-time value changes its result |
