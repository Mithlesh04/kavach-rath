# rath.User.signed_in

`user.signed_in() -> Bool` says whether someone is signed in: whether the user's `id` is not empty. On a public route, and in a context made for nobody, it is `false`. Its contract examples are `User(id: "u1").signed_in()` and `not User(id: "").signed_in()` ([src/lib.kav](../../../../packages/rath/src/lib.kav)); listed in the [rath README](../../../../packages/rath/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-someone](basic-someone.kav) | basic | positive | A user with an id is signed in |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 6 rows | An id or none, roles without an id, a copy made anonymous, a calling service |
| [nest-greeting-in-a-handler](nest-greeting-in-a-handler.kav) | nest | positive | Inside an `if` in a handler, called through `rath.context` |
| n/a | chain | | It gives a `Bool`; `nest` shows it in a condition |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 4 rows | One letter, Unicode, `"0"`, a UUID |
| [misuse-with-an-argument](misuse-with-an-argument.kav) | misuse | negative | An argument given to it |
| n/a | fails | | It can't fail |
| n/a | attack | | It enforces nothing: sign-in is Rath's ([app-auth](../app-auth/README.md)) |
