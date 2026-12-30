# rath.signon.start

`signon.start<S>(c: Sso<S>, secret key: Bytes, now_ms: Int) -> Response` is the answer to `GET /auth/sign-in`: a new state, nonce and PKCE verifier, kept in a sealed cookie of their own (`__Host-oidc`, ten minutes, `SameSite=Lax`, because the provider sends the browser back with a cross-site navigation), and a 302 to the provider. Every failure is a plain 401. `app.auth_oidc` serves it. Documented in [signon.kav](../../../../packages/rath/src/signon.kav), [decision 0011](../../../../docs/decisions/0011-single-sign-on-in-the-framework.md) and [guide 5](../../../../docs/guide/05-security.md#single-sign-on). It needs a `Connected`, so the cases connect to a fake provider (`Needs: net`).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-off-to-the-provider](basic-off-to-the-provider.kav) | basic | positive | 302, the provider's URL, the flow cookie |
| n/a | forms | | A function: one way to call it |
| n/a | layout | | Made by the tool from other cases |
| [inputs-what-the-url-carries](inputs-what-the-url-carries.kav) | inputs | positive | Client, callback, state, nonce, PKCE |
| n/a | nest, chain | | It gives the whole answer; the cases read its headers |
| n/a | places | | It uses no capability |
| [edges-each-sign-in-is-new](edges-each-sign-in-is-new.kav) | edges | positive | A new state each time |
| [misuse-key-as-text](misuse-key-as-text.kav) | misuse | negative | Text for the key |
| [fails-a-short-key](fails-a-short-key.kav) | fails | failure | A key that can't seal: a plain 401 |
| [attack-the-flow-is-sealed](attack-the-flow-is-sealed.kav) | attack | positive | State and nonce can't be read from the cookie |
