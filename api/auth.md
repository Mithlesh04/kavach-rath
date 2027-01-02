---
title: "auth"
nav_order: 2
parent: API
---

{% raw %}
# auth

Sign-in building blocks: signed tokens, sealed session cookies, passkeys, API keys, webhook signatures, and the checks of single sign-on (OpenID Connect). Pure: no capabilities. Passwords use Kavach's `crypto.hash_password` and `crypto.check_password` (Argon2id) directly.

## Signed tokens (`auth.jwt`)

```kavach
use auth.jwt

const key = try jwt.ed25519_key("2026-11", crypto.ed25519_secret())
const token = try jwt.sign(jwt.Claims(sub: "anna", iss: "https://id.example.com", aud: ["orders"], exp: now + 900), key)
const claims = try jwt.verify(token, [key], jwt.Check(issuer: "https://id.example.com", audience: "orders", now: now))
```

With Rath, one line: `app.auth_jwt([key], "https://id.example.com", "orders")`.

| Attack | What `verify` does |
|---|---|
| `alg: none`, or HS256 signed with the public key (algorithm confusion) | The algorithm comes from the key, never the token: `WrongAlgorithm` |
| Keys from the token (`jku`, `jwk`, `x5u`, `x5c`) or `crit` | Refused: `Unsupported(header)` |
| A changed claim | `BadSignature` |
| An old token, one not valid yet, from another issuer, for another service | `Expired`, `NotYet`, `WrongIssuer`, `WrongAudience` (30 s leeway for clocks) |
| A huge token | Refused before any work above 8 KB: `TooLarge` |
| Errors that leak | No error carries the token or its claims |

`Check` can't have an empty issuer or audience, so neither check can be skipped by accident. Several keys allow rotation: the token's `kid` picks one. Algorithms: EdDSA (Ed25519, recommended), ES256 (P-256), HS256 (one service signing and checking, 32-byte secret at least), and RS256 and PS256 for checking only (`rsa_key(kid, alg, n, e)`, 2048 to 8192 bits): identity providers sign with RSA, a service signs its own tokens with Ed25519 or P-256.

## Sealed session cookies (`auth.session`)

```kavach
use auth.session

const value = try session.seal(key, "__Host-sid", user_id.bytes(), expires: now + 86_400)
const header = session.set_cookie("__Host-sid", value, 86_400)
// later
const user_id = try session.open(key, "__Host-sid", session.cookies(cookie_header).get("__Host-sid") ?? "", now)
```

Sealed with AES-256-GCM: the browser can neither read nor change the value. Each value carries its expiry and its purpose (the cookie's name), so it can't be replayed in another cookie. `set_cookie` defaults to `HttpOnly; Secure; SameSite=Lax; Path=/`, and its contracts refuse `__Host-` cookies that aren't `Secure` with `Path=/`, and `SameSite=None` without `Secure`.

## Single sign-on (`auth.oidc`, `auth.jwk`)

OpenID Connect's code flow with PKCE, for signing in with Google, Microsoft Entra ID, Okta, Keycloak and others:

```kavach
const s = oidc.start("https://id.example.com/authorize", "shop", "https://shop.example.com/back")
// send the user to s.url; keep s.state, s.nonce, s.verifier in a sealed cookie
// …the provider sends the user back with ?code=…&state=…
if not oidc.same_state(s.state, given_state) { … }
// POST oidc.token_form(code, redirect_uri, "shop", s.verifier) to the token endpoint
const keys = (try jwk.read_set(jwks_text)).keys      // the provider's jwks_uri
const claims = try oidc.check_id_token(id_token, keys, "https://id.example.com", "shop", s.nonce, now)
```

`check_id_token` checks the signature with the provider's keys, the issuer, the audience (your client id), the expiry, and that the token was made for this sign-in (`nonce`). The PKCE challenge is checked against RFC 7636's test vector.

`jwk.read_set` reads RSA (RS256, PS256; no `alg` means RS256), EC P-256 and Ed25519 keys, and names the ones it skips, such as RSA keys under 2048 bits. Its tests check tokens signed by another implementation (Python's cryptography package). `discovery.read_provider(text, issuer)` reads a provider's settings from the document at `discovery.well_known(issuer)`: the issuer must match exactly (against mix-up attacks), the endpoints must be https (or `http://localhost`), and the provider must offer the code flow and PKCE with S256. These pieces are pure: fetching the documents and exchanging the code are calls to the provider, which `app.auth_oidc(…)` makes ([rath/src/sso.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/rath/src/sso.kav), [decision 0011](../decisions/0011-single-sign-on-in-the-framework.html)).

## Passkeys (`auth.passkey`)

```kavach
use auth.passkey
use auth.passkey.{Expected}

const options = passkey.creation_options("example.com", "Shop", user.id, user.id, c)    // to navigator.credentials.create
const made = try passkey.register(credential, Expected(challenge: c, origin: "https://example.com", site: "example.com"))
const count = try passkey.sign_in(credential, made, Expected(challenge: c2, origin: "https://example.com", site: "example.com"))
```

The browser's `credential.toJSON()` is read, so no CBOR is parsed. ES256, Ed25519 and RS256 (Windows Hello); attestation `"none"`. Each challenge must be used once: [guide 14](../guide/14-passkeys.html) shows the routes ([decision 0019](../decisions/0019-passkeys.html)).

| Attack | What the checks do |
|---|---|
| A look-alike site, or a frame on another site | `WrongSite`, `WrongOrigin` |
| A recorded response sent again | `WrongChallenge` once the challenge is used |
| Another device claiming the passkey's id | `BadSignature` |
| A copied key | `Cloned`, when its sign count goes back |

## Webhooks (`auth.webhook`)

```kavach
use auth.webhook

const id = try webhook.verify(r, key, now)                  // a Standard Webhooks request; its message id
const signed = webhook.headers(key, "msg_1", now, body)     // the headers of a delivery you send
webhook.target_ok("https://hooks.example.com/in")           // false for localhost, 10.0.0.5, 169.254.169.254
```

| Attack | What the checks do |
|---|---|
| A forged or changed request | `BadSignature`, compared in constant time |
| A recorded request sent again later | `OutOfWindow` past five minutes; drop repeats by message id within them |
| A subscriber's address on the sender's own network (SSRF) | `target_ok` is false |

`verify_github` and `verify_stripe` check those senders' formats. With Rath, `app.webhook(pattern, check, handler)` ([decision 0018](../decisions/0018-webhooks-both-ways.html)).

## API keys (`auth.apikey`)

```kavach
use auth.apikey

const made = apikey.new_key("shop_live")   // show made.shown once; store made.id and made.hash
apikey.check(given, stored_hash)            // constant-time
```

Only the hash is stored, so a leaked database leaks no keys. The prefix lets secret scanners find keys pushed to a repository by mistake.

## Details

- **A token without `kid`** is checked with the one key when `verify` is given one key, and refused with `UnknownKey` when it is given several.
- **`Malformed`'s reasons** are for people and logs; match the variant, not the text. Today they are "a token has three parts", "a part is not base64url", "a part is not text", "a part is not JSON", "a part is not a JSON object", "the signature is not base64url", "exp is missing" and "sub is missing".
- **A `jwt.Key`** may be changed with `with` outside its module: only its `pub` fields can change that way. Printed, its secret `signing` shows as `<secret>`.
- **`session.open`** refuses text over 8,192 characters with `Malformed`, before any work.
- **`session.cookies`** skips a piece without `=`, and keeps the first of a name given twice.
- **An empty state or nonce matches nothing:** `oidc.same_state("", "")` is `false`, and `check_id_token` with an empty expected nonce is `WrongNonce`.
- **An authorize endpoint with a query string** keeps it: `oidc.start` adds its own query after a `&`.
- **`jwk.read_set`'s skip reasons** name the key's `kid`: "not for signatures", "no x", "no y", "no n", "no e", "a P-256 point has 32-byte coordinates", "an Ed25519 key has 32 bytes", "RSA keys of 2048 to 8192 bits are taken", "a bad exponent" (empty, or over 8 bytes), and "… keys aren't supported" with the key's type, curve and algorithm.
- **`auth.format_version`** is 1. Values of version 1 carry no mark: a later format starts its values with a mark version 1 never starts with, so a service can read both while old cookies and tokens expire.

| File | What |
|---|---|
| [src/lib.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/auth/src/lib.kav) | The package's overview |
| [src/jwt.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/auth/src/jwt.kav) | Signed tokens |
| [src/session.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/auth/src/session.kav) | Sealed values, `set-cookie`, reading cookies |
| [src/apikey.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/auth/src/apikey.kav) | API keys |
| [src/passkey.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/auth/src/passkey.kav), [src/passkey.test.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/auth/src/passkey.test.kav) | Passkeys (WebAuthn): options, registration, sign-in; a stand-in device, and keys and signatures from another implementation |
| [src/webhook.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/auth/src/webhook.kav), [src/webhook.test.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/auth/src/webhook.test.kav) | Webhook signatures, both ways, and safe addresses to send to; checked against the formats' published samples |
| [src/jwk.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/auth/src/jwk.kav), [src/oidc.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/auth/src/oidc.kav) | Key sets; single sign-on |
| [src/discovery.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/auth/src/discovery.kav), [src/discovery.test.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/auth/src/discovery.test.kav) | A provider's settings, checked; another issuer, plain http and no PKCE refused |
| [src/jwk.test.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/auth/src/jwk.test.kav) | RSA key sets and tokens from another implementation; small keys and changed tokens refused |
| [src/jwt.test.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/auth/src/jwt.test.kav), [src/session.test.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/auth/src/session.test.kav), [src/oidc.test.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/auth/src/oidc.test.kav) | The attacks, refused; a sign-in with a fake provider |

{% endraw %}
