# rath.User.has

`user.has(role: String) -> Bool` says whether the user holds `role`, matched exactly: `"Admin"` is not `"admin"`. Handlers use it to check a role themselves (`if not ctx.user.has("admin") { fail ApiError.Forbidden }`); a route's `roles:` uses it too. Contract examples in [src/lib.kav](../../../../packages/rath/src/lib.kav); documented in [guide 5](../../../../docs/guide/05-security.md#roles) and the [rath README](../../../../packages/rath/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-one-role](basic-one-role.kav) | basic | positive | An admin has `admin` |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 8 rows | Held, not held, another case, a prefix, no roles, from an expression or a call |
| [chain-any-of-several](chain-any-of-several.kav) | chain | positive | Passed to `any` over several roles |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 5 rows | One letter, Unicode, `:`, a space, a URI-like role |
| [recipes-forbidden-in-a-handler](recipes-forbidden-in-a-handler.kav) | recipes | positive | A handler fails with `Forbidden` (403) for users without the role |
| [misuse-a-list-of-roles](misuse-a-list-of-roles.kav) | misuse | negative | A list where one role goes |
| n/a | fails | | It can't fail |
| n/a | attack | | Route roles are enforced by the pipeline: see [app-get mix-roles](../app-get/mix-roles.cases.toml) |
