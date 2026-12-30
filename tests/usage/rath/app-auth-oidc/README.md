# rath.App.auth_oidc

`app.auth_oidc(idp: Connected, client_id, secret client_secret, redirect, on_sign_in: fn(Claims, S) -> User ! AuthError, after: "/", sign_in_path: "/auth/sign-in", seconds: 43_200) -> App<S> uses Net` adds single sign-on through an OpenID Connect provider: `GET sign_in_path` sends the browser to the provider, and `GET` the path of `redirect` finishes the sign-in and sets the session cookie of `auth_session`, which must come first. It `require`s that session key, a `redirect` that is `https://` (or `http://localhost`), local paths for `after` and `sign_in_path`, and `seconds` from 1 to 400 days. Documented in [decision 0011](../../../../docs/decisions/0011-single-sign-on-in-the-framework.md), [guide 5](../../../../docs/guide/05-security.md#single-sign-on) and the [rath README](../../../../packages/rath/README.md).

`idp` comes from `sso.connect`, which fetches the provider's settings and keys, so every case that runs has `Needs: net`: it serves the fake provider of the fixture [rath_provider](../../fixtures/rath_provider.kav) (its discovery and keys) on `127.0.0.1:0` in its own process, as `packages/rath/src/sso.test.kav` does. A whole sign-in, with the code exchanged for an ID token, is tested there and not repeated.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-sign-in-starts](basic-sign-in-starts.kav) | basic | positive | `/auth/sign-in` answers 302 to the provider, with the `__Host-oidc` flow cookie |
| n/a | forms | | a method with one form; its named arguments are in `inputs` |
| [inputs-paths.cases.toml](inputs-paths.cases.toml) | inputs | positive, 7 rows | Own sign-in path, https and loopback redirects, `after` with a query, sessions of 1 second and 400 days |
| n/a | chain | | `auth_oidc` gives the app; every case chains it after `auth_session` |
| [misuse-without-net](misuse-without-net.kav) | misuse | negative | Called in a `pub fn` without `uses Net` |
| [misuse-session-seconds.cases.toml](misuse-session-seconds.cases.toml) | misuse | negative, 2 rows | `seconds: 0` and `-1` always break the `require` (7.7) |
| [fails-setup.cases.toml](fails-setup.cases.toml) | fails | failure, 9 rows | No `auth_session` first, an unsafe redirect, an `after` or sign-in path that isn't local, seconds worked out past 400 days: panics |
| [attack-callback-tricks.cases.toml](attack-callback-tricks.cases.toml) | attack | failure, 5 rows | No or a made-up flow cookie, a wrong or missing state, no code: a plain 401, no session cookie |
| [places-in-a-test](places-in-a-test.kav) | places | positive | In a `test` block that uses Net |
| n/a | places | | in a handler or a task: an app is built once, at start, where `main` connects to the provider |
| n/a | edges | | the limits of `seconds` (1 and 400 days) are rows of `inputs-paths`; past them, `misuse` and `fails` |
| n/a | stages | | `misuse-session-seconds` (a literal, compile error) and the last row of `fails-setup` (worked out while running, panic) are the pair |
