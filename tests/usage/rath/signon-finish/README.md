# rath.signon.finish

`signon.finish<S>(c: Sso<S>, secret key: Bytes, cookie: String, r: Request, state: S, now_ms: Int) -> Response uses Net` answers the provider's callback: it opens the flow cookie, compares the state in constant time, exchanges the code (with the PKCE verifier), checks the ID token, asks `on_sign_in` who the user is, sets the session cookie `cookie`, deletes the flow cookie, and sends the browser to `c.after`, a fixed path of this site. Every failure is the same plain 401; the reason goes to the log as `SignInFailed`. `app.auth_oidc` serves it at the path of `redirect`. Documented in [signon.kav](../../../../packages/rath/src/signon.kav), [decision 0011](../../../../docs/decisions/0011-single-sign-on-in-the-framework.md) and [guide 5](../../../../docs/guide/05-security.md#single-sign-on). The cases run a whole sign-in against a fake provider with a token endpoint (the fixture `rath_provider`, `Needs: net`). The base project keeps the console log off, so the `SignInFailed` line stays out of the output.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-signed-in-and-sent-on](basic-signed-in-and-sent-on.kav) | basic | positive | 302 to `after`, the session cookie set, the flow cookie deleted |
| n/a | forms | | A function: one way to call it |
| n/a | layout | | Made by the tool from other cases |
| n/a | inputs | | Its inputs' values are the attack rows |
| n/a | nest, chain | | It gives the whole answer |
| [places-in-a-raw-route](places-in-a-raw-route.kav) | places | positive | As an app's raw route, through `handle` |
| n/a | places (test, task) | | Shown for [sso-connect](../sso-connect/README.md) and [sso-verified](../sso-verified/README.md) |
| [misuse-without-uses-net](misuse-without-uses-net.kav) | misuse | negative | A `pub fn` with no `uses Net` |
| [misuse-state-of-another-type](misuse-state-of-another-type.kav) | misuse | negative | A state of another type |
| n/a | fails | | Each failure is an attack row: a plain 401 |
| [attack-failed-callbacks.cases.toml](attack-failed-callbacks.cases.toml) | attack | failure, 9 rows | No flow cookie, wrong, doubled or missing state, no code, a refused code, the provider's error, a forged or expired flow cookie: a plain 401 that says nothing of why |
| [attack-the-place-after-is-fixed](attack-the-place-after-is-fixed.kav) | attack | positive | `after`, `redirect_uri`, `next` in the query change nothing (no open redirect) |
