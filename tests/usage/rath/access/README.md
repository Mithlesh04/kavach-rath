# rath.Access

`rath.Access = SignedIn | Public | Optional`: who may call a route, given as `access:` to `get`, `post`, `put`, `patch`, `delete`, `serve`, `raw` and `docs`. `SignedIn`, the default, needs someone the app's `auth` signs in; `Public` takes anyone, and the handler sees no user; `Optional` takes anyone, and the handler sees the user when one is signed in. On an optional route a bad or expired token gives no user, a session cookie sent from another site is refused, and no shared cache may keep an answer. Documented in [decision 0012](../../../../docs/decisions/0012-optional-sign-in-on-public-routes.md), [guide 5](../../../../docs/guide/05-security.md#pages-for-everyone-that-know-who-is-signed-in) and the [rath README](../../../../packages/rath/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-optional-knows-the-user](basic-optional-knows-the-user.kav) | basic | positive | the user when signed in, no user otherwise |
| [forms-each-variant](forms-each-variant.kav) | forms | positive | each variant on one route: 401, 200, 200 |
| n/a | layout | | Made by the tool from the other cases |
| n/a | inputs | | A union: its variants are shown in forms |
| n/a | types | | No generics |
| n/a | nest | | Shown in forms: the value passed straight to `get` |
| n/a | chain | | A union has no methods of its own |
| n/a | places | | Given where the app is built, as every route option is |
| n/a | mix | | Shown with sessions in attack |
| [edges-a-bad-token-is-anyone](edges-a-bad-token-is-anyone.kav) | edges | positive | a bad token: no user, not 401; `no-store` and `vary` |
| [misuse-public-as-a-flag](misuse-public-as-a-flag.kav) | misuse | negative | `public: true`, the 1.0 flag: `arguments` |
| [fails-optional-without-auth](fails-optional-without-auth.kav) | fails | failure | no `auth`: `NoAuth`; with roles: `PublicWithRoles` |
| [attack-a-cookie-from-another-site](attack-a-cookie-from-another-site.kav) | attack | positive | a session cookie from another site: 403 |
| n/a | recipes | | Shown in guide 5's product page |
| n/a | stages | | Checked when the app starts, in fails |
