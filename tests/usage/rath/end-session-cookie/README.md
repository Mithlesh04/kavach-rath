# rath.end_session_cookie

`rath.end_session_cookie(cookie: String = "__Host-sid") -> String` gives the `set-cookie` value that signs the user out: `__Host-sid=; Path=/; Max-Age=0; SameSite=Lax; HttpOnly; Secure`. It requires a name that passes [`cookie_ok`](../cookie-ok/README.md). Contract in [src/lib.kav](../../../../packages/rath/src/lib.kav); listed in the [rath README](../../../../packages/rath/README.md) and [guide 5](../../../../docs/guide/05-security.md#sessions-in-a-cookie).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-default-cookie](basic-default-cookie.kav) | basic | positive | The default cookie, ended |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 4 rows | The default, named or not; another name |
| [nest-in-a-sign-out-handler](nest-in-a-sign-out-handler.kav) | nest | positive | Inside `set_header` in a sign-out handler |
| n/a | chain | | It gives text that goes straight into a header; `nest` shows it |
| [edges-shortest-name](edges-shortest-name.kav) | edges | positive | `__Host-s` |
| [fails-name-without-host-prefix](fails-name-without-host-prefix.kav) | fails | failure | `cookie: "sid"`: a contract panic |
| [misuse-a-user](misuse-a-user.kav) | misuse | negative | A User where the cookie's name goes |
| n/a | attack | | It makes a header value; the name rule is shown in `fails` and in [cookie-ok](../cookie-ok/README.md) |
