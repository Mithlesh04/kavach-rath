---
title: "0011. Single sign-on in the framework"
nav_order: 11
parent: Decisions
---

{% raw %}
# 0011. Single sign-on in the framework

- **Status:** Proposed
- **Date:** 2026-11-13

## Context

Most companies sign their people in through an identity provider: Google, Microsoft Entra ID, Okta, Keycloak. The `auth` package already has every check of OpenID Connect's code flow (`auth.oidc`: PKCE, state, nonce, the ID token's signature, issuer, audience and expiry; `auth.jwk`: RSA, P-256 and Ed25519 key sets). What is missing is the part that talks to the provider (fetching its settings and keys, exchanging the code), which needs Kavach's `http.request` (R6), and one line in the app that sets it all up.

Getting the flow wrong is a common source of account takeovers: no `state` (login CSRF), no `nonce` (replayed tokens), no PKCE (stolen codes), a redirect to a URL taken from the query (open redirect), an issuer not checked against the discovery document (mix-up attacks), keys fetched on every request (a slow provider becomes your outage).

## Decision

```kavach
const google = try sso.connect("https://accounts.google.com", time.now_ms())   // at start; issuer checked exactly
app.auth_session(session_key)
   .auth_oidc(google, "shop", try env("OIDC_SECRET"), "https://shop.example.com/auth/callback",
              users.from_claims, after: "/")
```

- **Two routes**, added by `auth_oidc`: `GET /auth/sign-in` sends the browser to the provider; `GET /auth/callback` finishes. Both are public and left out of the API docs.
- **Sign-in** makes a new `state`, `nonce` and PKCE verifier (`oidc.start`) and keeps them in a sealed cookie of its own (`__Host-oidc`, ten minutes, `SameSite=Lax`, because the callback is a cross-site top-level navigation), then answers 302 to the provider.
- **The callback** opens that cookie, compares `state` in constant time, exchanges the code at the token endpoint (`client_secret_basic`, form-encoded, over TLS), checks the ID token (`oidc.check_id_token`), deletes the cookie, and calls `on_sign_in(claims, state) -> User ! AuthError`, where the app finds or creates its own user. `claims.email` is set only when the provider says it verified it (`email_verified`): some providers let users type any email, so matching users by an unverified one is an account takeover (the "nOAuth" attacks on Entra ID apps). The app identifies a user by `claims.iss` and `claims.sub`. The session cookie of `auth_session` is then set for that user, and the browser goes to `after`: a fixed path, never one from the request.
- **Keys** come from the discovery document's `jwks_uri`, kept in memory (`Shared`) and fetched again at most once a minute, only when a token names a key id the set doesn't have (key rotation).
- **Errors** never show the provider's answer to the browser: the user gets a plain 401 page, and the log gets a `SignInFailed` event with the reason.
- `auth_oidc` needs `auth_session` first, a `redirect` that is `https://` (or `http://localhost`), and an `after` that is a path of this site; each is a `require`, so a wrong setup stops the program at start.

## Rejected

- **Leaving the flow to each app** with the `auth` package's pieces: every app would repeat the same security-critical steps.
- **Tokens in the browser (implicit flow, or the SPA holding the ID token):** the OAuth 2.0 Security Best Current Practice (RFC 9700) advises against it; a server-side session cookie keeps tokens out of JavaScript's reach.
- **Keeping the provider's access and refresh tokens:** Rath signs the user in; an app that calls the provider's APIs keeps them itself, encrypted, in its own store.

## Built (2026-11-13)

`App.auth_oidc` (`rath/src/setup.kav`), the routes (`signon.kav`) and the provider calls (`sso.kav`, over Kavach's `http.request`), with a whole sign-in tested against a fake provider in the same process: PKCE checked by the provider, a wrong state and a missing flow cookie refused. Not yet tried against a real provider.

## Consequences

Single sign-on is one line plus a function that maps claims to the app's user. It rests on Kavach's `http.request` for discovery, keys and the token exchange. The tests run the whole flow against a fake provider in the same process.

{% endraw %}
