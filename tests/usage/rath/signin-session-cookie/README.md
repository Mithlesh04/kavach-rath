# rath.signin.session_cookie

`signin.session_cookie(secret key: Bytes, user: User, seconds: Int, cookie: String) -> String ! CryptoError` gives the `set-cookie` value that signs `user` (id and roles) in for `seconds`: the value sealed with AES-256-GCM, then `Path=/; Max-Age=…; SameSite=Lax; HttpOnly; Secure`. `require seconds > 0 and seconds <= max_session`, and a cookie name that is cookie-safe without `=`. `rath.session_cookie` (in `lib.kav`) wraps it with the `__Host-sid` default. `app.auth_session` reads the cookie back, and refuses unsafe requests from other sites (CSRF). Documented in [signin.kav](../../../../packages/rath/src/signin.kav), [guide 5](../../../../docs/guide/05-security.md#sessions-in-a-cookie) and [decision 0007](../../../../docs/decisions/0007-csrf-by-fetch-metadata.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-sign-anna-in](basic-sign-anna-in.kav) | basic | positive | Its name and attributes |
| n/a | forms | | A function: one way to call it |
| n/a | layout | | Made by the tool from other cases |
| [inputs-seconds.cases.toml](inputs-seconds.cases.toml) | inputs | positive, 4 rows | 1 second to 400 days, as `Max-Age` |
| [inputs-key-from-crypto](inputs-key-from-crypto.kav) | inputs | positive | A key from `crypto.aes_key()`, a user with roles |
| [inputs-another-cookie-name](inputs-another-cookie-name.kav) | inputs | positive | Another `__Host-` name |
| n/a | types | | Takes one set of types |
| [nest-in-set-header](nest-in-set-header.kav) | nest | positive | Inside `ctx.set_header` in a sign-in handler |
| [chain-into-a-cookie-header](chain-into-a-cookie-header.kav) | chain | positive | Cut to `name=value`, sent back, signs in |
| n/a | places | | Pure: no capability, so no place differs |
| [mix-cors-origin-with-credentials](mix-cors-origin-with-credentials.kav) | mix | positive | An origin CORS allows with credentials is trusted |
| [mix-roles-sealed-in-the-cookie](mix-roles-sealed-in-the-cookie.kav) | mix | positive | Roles travel sealed: 200 for an admin, 403 for a buyer |
| [edges-reads-from-another-site](edges-reads-from-another-site.kav) | edges | positive | A cross-site GET is answered |
| [edges-no-origin-no-fetch-site](edges-no-origin-no-fetch-site.kav) | edges | positive | Neither header: not a browser, answered |
| [misuse-zero-seconds](misuse-zero-seconds.kav) | misuse | negative | `0` seconds breaks the `require` (kavach 7.7) |
| [misuse-key-as-text](misuse-key-as-text.kav) | misuse | negative | Text for the key |
| [misuse-without-catch](misuse-without-catch.kav) | misuse | negative | No `try` or `catch` |
| [fails-a-short-key](fails-a-short-key.kav) | fails | failure | A 16-byte key: `BadKey` |
| [attack-csrf-origin.matrix.toml](attack-csrf-origin.matrix.toml) | attack | positive, 4 × 8 full | POST, PUT, PATCH, DELETE from same, plain-http, other, `null`, suffix, prefix, port and sibling origins |
| [attack-csrf-fetch-site.matrix.toml](attack-csrf-fetch-site.matrix.toml) | attack | positive, 4 × 4 full | `sec-fetch-site` without `origin` |
| [attack-plain-http-over-https](attack-plain-http-over-https.kav) | attack | positive | `http://` on its own host refused when served over HTTPS |
| [attack-forged-cookies.cases.toml](attack-forged-cookies.cases.toml) | attack | positive, 7 rows | Made-up, empty, changed, cut, huge, other-key and renamed cookies sign nobody in |
| n/a | recipes | | The chain and nest cases are the guide's sign-in |
| [stages-past-400-days-worked-out](stages-past-400-days-worked-out.kav) | stages | failure | Past `max_session`, known only while running: a panic |
