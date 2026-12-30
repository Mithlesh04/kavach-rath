# rath.signon.Sso

`signon.Sso<S> { idp: Connected, client_id: String, secret client_secret: String, redirect: String, after: String, on_sign_in: fn(Claims, S) -> User ! AuthError, seconds: Int }` is what single sign-on needs: the provider and its keys, this app's client at the provider, where the provider sends the browser back, where the browser goes after, how a user is found from their claims (by `claims.iss` and `claims.sub`, never by email), and how long the session lasts. `app.auth_oidc` makes one; `signon.start` and `signon.finish` take it. Documented in [signon.kav](../../../../packages/rath/src/signon.kav), [decision 0011](../../../../docs/decisions/0011-single-sign-on-in-the-framework.md) and [guide 5](../../../../docs/guide/05-security.md#single-sign-on).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-what-a-sign-in-needs](basic-what-a-sign-in-needs.kav) | basic | positive | Made and read (Needs: net) |
| [forms-a-state-of-its-own](forms-a-state-of-its-own.kav) | forms | positive | Generic in the app's state |
| n/a | layout | | Made by the tool from other cases |
| n/a | edges | | It has no contract; `after` and `seconds` are checked by `app.auth_oidc` |
| [misuse-printing-the-client-secret](misuse-printing-the-client-secret.kav) | misuse | negative | The secret can't be printed |
| [misuse-on-sign-in-gives-text](misuse-on-sign-in-gives-text.kav) | misuse | negative | `on_sign_in` of the wrong type |
| [misuse-seconds-left-out](misuse-seconds-left-out.kav) | misuse | negative | `seconds` left out |
| n/a | attack | | The flow's attacks are in [signon-finish](../signon-finish/README.md) |
