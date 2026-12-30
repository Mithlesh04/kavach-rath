# auth.session.SameSite

`session.SameSite = Strict | Lax | None`: how a cookie travels to other sites: `Strict` never, `Lax` on top-level links only (the default), `None` always, which needs `Secure`. Documented in [packages/auth/src/session.kav](../../../../packages/auth/src/session.kav) and [guide 5](../../../../docs/guide/05-security.md#sessions-in-a-cookie).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-lax-by-default](basic-lax-by-default.kav) | basic | positive | the default |
| [forms-every-variant.cases.toml](forms-every-variant.cases.toml) | forms | positive, 3 rows | each variant in `set_cookie` |
| n/a | layout | | made by the tool from other cases |
| [edges-none-needs-secure](edges-none-needs-secure.kav) | edges | failure | `None` without `Secure` breaks a `require` |
| [misuse-text-for-the-variant](misuse-text-for-the-variant.kav) | misuse | negative | `"Strict"` as text |
