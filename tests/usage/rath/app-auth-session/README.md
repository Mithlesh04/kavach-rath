# rath.App.auth_session

`app.auth_session(secret key: Bytes, cookie: String = "__Host-sid", still_valid: (fn(User, Int, S) -> Bool)? = none) -> App<S>` signs requests in with a sealed session cookie made by `rath.session_cookie` with the same 32-byte key. Unsafe requests (`POST`, `PUT`, `PATCH`, `DELETE`) to routes that need sign-in are refused with 403 when they come from another site (CSRF). It `require`s `key.len() == 32 and cookie_ok(cookie)`. With `still_valid`, each request with a cookie also asks it, with the user, when the session was made (seconds since 1970) and the state; `false` is a 401. Documented in [guide 5](../../../../docs/guide/05-security.md#sessions-in-a-cookie), [decision 0007](../../../../docs/decisions/0007-csrf-by-fetch-metadata.md) and the [rath README](../../../../packages/rath/README.md).

The key in these cases is `"k".repeat(32).bytes()`: fixed, so every run is the same. Real apps use `crypto.aes_key()`. The cross-site rules and forged cookies, through an app with `auth_session`, are in [signin-session-cookie](../signin-session-cookie/README.md) and linked below, not copied.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-sign-in-then-order](basic-sign-in-then-order.kav) | basic | positive | A sign-in handler sets the cookie; the next request is signed in |
| n/a | forms | | a method with one form |
| [inputs-own-cookie-name](inputs-own-cookie-name.kav) | inputs | positive | Another `__Host-` cookie name, the same on both sides |
| n/a | chain | | `auth_session` gives the app; every case chains routes after it |
| [../signin-session-cookie/mix-cors-origin-with-credentials.kav](../signin-session-cookie/mix-cors-origin-with-credentials.kav) | mix | positive | An origin the CORS policy allows with credentials passes the cross-site check |
| [inputs-still-valid-signed-out-everywhere](inputs-still-valid-signed-out-everywhere.kav) | inputs | positive | `still_valid`: a user signed out everywhere is 401; another user isn't |
| [edges-still-valid-made-before-a-cutoff](edges-still-valid-made-before-a-cutoff.kav) | edges | positive | `still_valid` by when the session was made: before a cutoff 401, after it 200 |
| [edges-shortest-cookie-name](edges-shortest-cookie-name.kav) | edges | positive | `__Host-a`, the shortest name allowed |
| [../signin-session-cookie/edges-reads-from-another-site.kav](../signin-session-cookie/edges-reads-from-another-site.kav) | edges | positive | A cross-site GET is answered |
| [../signin-session-cookie/edges-no-origin-no-fetch-site.kav](../signin-session-cookie/edges-no-origin-no-fetch-site.kav) | edges | positive | Neither header: not a browser, answered |
| [misuse-key-as-text](misuse-key-as-text.kav) | misuse | negative | Text where the 32-byte key goes |
| [fails-bad-key-or-cookie.cases.toml](fails-bad-key-or-cookie.cases.toml) | fails | failure, 8 rows | Keys of 0, 16, 31 and 33 bytes; names without `__Host-`, with a space or `=`: the `require` panics |
| [attack-cross-site-before-sign-in](attack-cross-site-before-sign-in.kav) | attack | failure | A cross-site POST is 403 before any cookie is read; a public route isn't checked |
| [../signin-session-cookie/attack-csrf-origin.matrix.toml](../signin-session-cookie/attack-csrf-origin.matrix.toml) | attack | matrix | Every unsafe method from every kind of origin |
| [../signin-session-cookie/attack-csrf-fetch-site.matrix.toml](../signin-session-cookie/attack-csrf-fetch-site.matrix.toml) | attack | matrix | `sec-fetch-site` without `origin` |
| [../signin-session-cookie/attack-plain-http-over-https.kav](../signin-session-cookie/attack-plain-http-over-https.kav) | attack | positive | `http://` on its own host refused over HTTPS |
| [../signin-session-cookie/attack-forged-cookies.cases.toml](../signin-session-cookie/attack-forged-cookies.cases.toml) | attack | 7 rows | Forged cookies sign nobody in |
| n/a | places | | no capability; called where the app is built |
| n/a | stages | | its `require` compares no parameter with a number (7.7), so it is a panic at every stage; `fails` shows it |
