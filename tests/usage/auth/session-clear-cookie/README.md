# auth.session.clear_cookie

`session.clear_cookie(name: String) -> String`: the `set-cookie` value that removes cookie `name`: `set_cookie(name, "", 0)`, with the same safe attributes. `require cookie_safe(name)`. Documented in [packages/auth/src/session.kav](../../../../packages/auth/src/session.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-remove-the-session](basic-remove-the-session.kav) | basic | positive | the contract's example |
| n/a | forms | | one function form |
| n/a | layout | | made by the tool from other cases |
| [inputs-the-same-as-set-cookie](inputs-the-same-as-set-cookie.kav) | inputs | positive | a name in a variable; equal to `set_cookie(name, "", 0)` |
| n/a | types | | takes and gives `String` |
| [nest-in-a-sign-out](nest-in-a-sign-out.kav) | nest | positive | inside a record literal |
| n/a | chain | | covered by nest |
| n/a | places | | pure, no capability |
| n/a | edges | | one text; a `__Host-` name is the basic case, an unsafe one is misuse |
| [misuse-an-unsafe-name](misuse-an-unsafe-name.kav) | misuse | failure | a space in the name: the `require` panics |
| [misuse-no-name](misuse-no-name.kav) | misuse | negative | the name left out |
| n/a | fails | | never fails |
| n/a | attack | | a value can't be given, so there is nothing to inject |
| n/a | recipes | | `rath.end_session_cookie` is the recipe, under `rath/` |
| n/a | stages | | its `require` calls a function: always checked while running (kavach 7.7) |
