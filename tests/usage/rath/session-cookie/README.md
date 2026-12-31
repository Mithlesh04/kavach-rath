# rath.session_cookie

`rath.session_cookie(secret key: Bytes, user: User, seconds: Int, cookie: String = "__Host-sid") -> String ! CryptoError` gives the `set-cookie` value that signs `user` in for `seconds`, sealed with `key` (32 bytes, from `crypto.aes_key()`). A sign-in handler sends it with `ctx.set_header("set-cookie", …)`, in an app using `auth_session` with the same key and cookie. It requires `seconds > 0 and seconds <= signin.max_session` (400 days) and a cookie name that passes [`cookie_ok`](../cookie-ok/README.md). Contract in [src/lib.kav](../../../../packages/rath/src/lib.kav); documented in [guide 5](../../../../docs/guide/05-security.md#sessions-in-a-cookie) and the [rath README](../../../../packages/rath/README.md).

The sealed value is random; cases print only its name, `Max-Age` and flags.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-sealed-cookie](basic-sealed-cookie.kav) | basic | positive | `__Host-sid`, `Max-Age=60`, `HttpOnly; Secure` |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 5 rows | A minute, a day with roles, its own cookie name, named arguments, seconds from a sum |
| [chain-sign-in-then-order](chain-sign-in-then-order.kav) | chain | positive | Set by a sign-in handler, sent back, signs the next request in |
| [edges-seconds.cases.toml](edges-seconds.cases.toml) | edges | positive, 3 rows | 1 second, one under 400 days, 400 days |
| [stages-zero-seconds](stages-zero-seconds.kav) | stages | negative | 0 written out: refused while compiling (Kavach 7.7) |
| [fails-past-400-days](fails-past-400-days.kav) | fails | failure | 401 days worked out while running: a contract panic |
| [fails-cookie-name-without-host-prefix](fails-cookie-name-without-host-prefix.kav) | fails | failure | `cookie: "sid"`: a contract panic |
| [misuse-without-catch](misuse-without-catch.kav) | misuse | negative | No `try` or `catch` |
| [misuse-key-as-text](misuse-key-as-text.kav) | misuse | negative | Text where the key's bytes go |
| [fails-a-short-key](fails-a-short-key.kav) | fails | failure | a 16-byte key: `BadKey` |
| n/a | attack | | A forged or tampered cookie is refused by `auth_session`: see [app-auth-session](../app-auth-session/README.md) |
