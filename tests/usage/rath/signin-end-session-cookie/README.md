# rath.signin.end_session_cookie

`signin.end_session_cookie(cookie: String) -> String` gives the `set-cookie` value that removes the session cookie `cookie`: an empty value with `Max-Age=0`. `require cookie_ok(cookie)`. `rath.end_session_cookie()` (in `lib.kav`) wraps it with the `__Host-sid` default. Documented in [signin.kav](../../../../packages/rath/src/signin.kav) and [guide 5](../../../../docs/guide/05-security.md#sessions-in-a-cookie).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-sign-out](basic-sign-out.kav) | basic | positive | The example: `__Host-sid` |
| n/a | forms | | A function: one way to call it |
| n/a | layout | | Made by the tool from other cases |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 3 rows | Other `__Host-` names, from a variable |
| n/a | types | | Takes only `String` |
| [nest-in-a-sign-out-handler](nest-in-a-sign-out-handler.kav) | nest | positive | Inside `ctx.set_header` |
| [chain-attributes-split](chain-attributes-split.kav) | chain | positive | Split and counted |
| n/a | places | | Pure: no capability, so no place differs |
| n/a | mix | | The nest case mixes it with a handler and an app |
| [misuse-a-number-for-the-name](misuse-a-number-for-the-name.kav) | misuse | negative | A number for the name |
| [fails-unsafe-names.cases.toml](fails-unsafe-names.cases.toml) | fails | failure, 6 rows | Empty, `=`, `;`, space, `,`, no `__Host-`: a contract panic |
| [attack-header-injection-in-the-name](attack-header-injection-in-the-name.kav) | attack | failure | A name that adds `Domain=` is refused |
| n/a | recipes | | The nest case is the sign-out recipe |
| n/a | stages | | Its `require` compares no number, so kavach 7.7 doesn't apply |
