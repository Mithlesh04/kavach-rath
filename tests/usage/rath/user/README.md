# rath.User

`type User { id: String, roles: [String] = [], via: String = "" }` is who made a request, as the app's `auth` function found them. On a public route nobody need be signed in, and `id` is `""`. `via` is the calling service, with internal tokens. Its methods are [`signed_in`](../user-signed-in/README.md) and [`has`](../user-has/README.md). Documented in the [rath README](../../../../packages/rath/README.md), [guide 5](../../../../docs/guide/05-security.md) and [decision 0012](../../../../docs/decisions/0012-optional-sign-in-on-public-routes.md) (which describes today's public routes).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-make-and-read](basic-make-and-read.kav) | basic | positive | Made with an id and roles, its fields read back |
| [forms.cases.toml](forms.cases.toml) | forms | positive, 7 rows | Only the id, every field, another order, `with`, nobody, an expression |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 7 rows | An empty id, Unicode, a UUID, repeated, empty and many roles |
| [mix-public-route-sees-nobody](mix-public-route-sees-nobody.kav) | mix | positive | A public route sees `User(id: "")` even with a good token; a signed-in one sees the user |
| [misuse-without-an-id](misuse-without-an-id.kav) | misuse | negative | Only roles, no id |
| [misuse-number-id](misuse-number-id.kav) | misuse | negative | A number for the id |
| [misuse-name-field](misuse-name-field.kav) | misuse | negative | A field User doesn't have |
| n/a | fails | | Making a User can't fail: it has no invariant |
| n/a | attack | | User enforces nothing; sign-in is enforced by [app-auth](../app-auth/README.md) and roles by [app-get](../app-get/README.md) |
