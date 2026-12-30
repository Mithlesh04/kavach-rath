# auth.session.set_cookie

`session.set_cookie(name: String, value: String, max_age: Int, same_site: SameSite = SameSite.Lax, http_only: Bool = true, secure: Bool = true, path: String = "/") -> String`: the `set-cookie` value for a cookie, `HttpOnly` and `Secure` unless turned off. Its contracts: the name and a non-empty value are cookie-safe and the name has no `=`; `max_age >= 0`; a `__Host-` name is `Secure` with `Path=/`; `SameSite=None` needs `Secure`. Documented in [the auth README](../../../../packages/auth/README.md#sealed-session-cookies-authsession) and [packages/auth/src/session.kav](../../../../packages/auth/src/session.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-the-safe-defaults](basic-the-safe-defaults.kav) | basic | positive | the contract's example |
| n/a | forms | | named arguments are in the matrix |
| n/a | layout | | made by the tool from other cases |
| [inputs-every-setting.matrix.toml](inputs-every-setting.matrix.toml) | inputs | positive; matrix, full | SameSite × HttpOnly × Secure × path |
| n/a | types | | takes `String`, `Int`, `SameSite`, `Bool`; gives `String` |
| [nest-in-a-header-list](nest-in-a-header-list.kav) | nest | positive | inside a list literal |
| n/a | chain | | covered by `seal`'s chain |
| n/a | places | | pure, no capability |
| [edges-ages-and-values.cases.toml](edges-ages-and-values.cases.toml) | edges | positive, 3 rows | age 0, an empty value, a year |
| [misuse-unsafe-settings.cases.toml](misuse-unsafe-settings.cases.toml) | misuse | failure, 5 rows | `__Host-` not secure or on a sub-path, `None` not secure, `=` in the name, no name |
| n/a | fails | | never fails: unsafe settings break a `require` |
| [attack-a-value-that-adds-attributes](attack-a-value-that-adds-attributes.kav) | attack | failure | `;` in a value from a request |
| n/a | recipes | | `rath.session_cookie` is the recipe, under `rath/` |
| [stages-an-age-known-while-compiling](stages-an-age-known-while-compiling.kav) | stages | negative | `-1` written: `always-fails` |
| [stages-an-age-worked-out-while-running](stages-an-age-worked-out-while-running.kav) | stages | failure | the same, worked out: a panic |
