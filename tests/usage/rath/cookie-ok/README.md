# rath.cookie_ok

`rath.cookie_ok(name: String) -> Bool` says whether `name` can name a sign-in cookie: it must start with `__Host-` and have more after it, with no space, so the browser keeps the cookie to this host over HTTPS and a sibling subdomain can't plant one that wins (session fixation). `session_cookie`, `end_session_cookie` and `auth_session` require it. Contract examples in [src/lib.kav](../../../../packages/rath/src/lib.kav); the rule is in [guide 5](../../../../docs/guide/05-security.md#sessions-in-a-cookie).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-host-cookie](basic-host-cookie.kav) | basic | positive | `__Host-sid` |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 8 rows | Good names; no prefix, the prefix alone, a space, `__Secure-`, lowercase `__host-`, empty |
| [nest-checked-before-use](nest-checked-before-use.kav) | nest | positive | Inside an `if`, a setting checked with a fallback |
| n/a | chain | | It gives a `Bool`; `nest` shows it used |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 3 rows | The prefix and one letter; the prefix alone; built from parts |
| [misuse-a-list-of-names](misuse-a-list-of-names.kav) | misuse | negative | A list of names |
| n/a | fails | | It can't fail; the functions that require it panic: [session-cookie](../session-cookie/README.md), [end-session-cookie](../end-session-cookie/README.md) |
| n/a | attack | | It is the check, not where a cookie arrives; a planted cookie is refused by [app-auth-session](../app-auth-session/README.md) |
