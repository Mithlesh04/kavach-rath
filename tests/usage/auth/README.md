# auth

Usage cases for the [auth package](../../../packages/auth/README.md): signed tokens (`auth.jwt`), identity providers' key sets (`auth.jwk`), single sign-on (`auth.oidc`, `auth.discovery`), sealed session cookies (`auth.session`), API keys (`auth.apikey`). The package is pure: no case needs a capability, the network or the real clock. Times are fixed numbers (seconds since 1970) and keys are made fresh for each run, so no case prints a token, a key or a secret. Security items have `attack` cases: `alg: none`, algorithm confusion, keys named in the token, changed claims, other signers, expired and replayed tokens and cookies, mix-up attacks, login CSRF, cookie injection.

Cases count hand-written files plus table rows; a matrix counts once.

| Item | Kind | Cases | About |
|---|---|---|---|
| [format-version](format-version/README.md) | constant | 4 | `auth.format_version` |
| [jwt-algorithm](jwt-algorithm/README.md) | union | 5 | `jwt.Algorithm`: EdDSA, ES256, HS256, RS256, PS256 |
| [jwt-key](jwt-key/README.md) | type | 11 | `jwt.Key`: a key with its id, made only by the module |
| [jwt-claims](jwt-claims/README.md) | type | 7 | `jwt.Claims`: what a token says |
| [jwt-check](jwt-check/README.md) | type | 14 | `jwt.Check`: issuer, audience, time, leeway |
| [jwt-jwt-error](jwt-jwt-error/README.md) | union | 4 | `jwt.JwtError`: why a token is refused |
| [jwt-ed25519-key](jwt-ed25519-key/README.md) | function | 8 | `jwt.ed25519_key` |
| [jwt-es256-key](jwt-es256-key/README.md) | function | 6 | `jwt.es256_key` |
| [jwt-public-key](jwt-public-key/README.md) | function | 8 | `jwt.public_key`: a key that only checks |
| [jwt-rsa-key](jwt-rsa-key/README.md) | function | 13 | `jwt.rsa_key`: 2048 to 8192 bits |
| [jwt-hs256-key](jwt-hs256-key/README.md) | function | 12 | `jwt.hs256_key`: 32 bytes at least |
| [jwt-sign](jwt-sign/README.md) | function | 11 | `jwt.sign` |
| [jwt-verify](jwt-verify/README.md) | function | 55 | `jwt.verify`: every check and attack |
| [jwk-jwk-error](jwk-jwk-error/README.md) | union | 4 | `jwk.JwkError` |
| [jwk-key-set](jwk-key-set/README.md) | type | 4 | `jwk.KeySet` |
| [jwk-read-set](jwk-read-set/README.md) | function | 19 | `jwk.read_set`: a provider's keys |
| [oidc-sign-in](oidc-sign-in/README.md) | type | 4 | `oidc.SignIn` |
| [oidc-oidc-error](oidc-oidc-error/README.md) | union | 4 | `oidc.OidcError` |
| [oidc-challenge-of](oidc-challenge-of/README.md) | function | 6 | `oidc.challenge_of`: PKCE |
| [oidc-start](oidc-start/README.md) | function | 16 | `oidc.start`: the sign-in URL |
| [oidc-same-state](oidc-same-state/README.md) | function | 10 | `oidc.same_state`: login CSRF |
| [oidc-token-form](oidc-token-form/README.md) | function | 6 | `oidc.token_form`: the code exchange |
| [oidc-check-id-token](oidc-check-id-token/README.md) | function | 12 | `oidc.check_id_token`, and a whole sign-in |
| [discovery-provider](discovery-provider/README.md) | type | 4 | `discovery.Provider` |
| [discovery-discovery-error](discovery-discovery-error/README.md) | union | 4 | `discovery.DiscoveryError` |
| [discovery-well-known](discovery-well-known/README.md) | function | 7 | `discovery.well_known` |
| [discovery-secure-url](discovery-secure-url/README.md) | function | 15 | `discovery.secure_url` |
| [discovery-read-provider](discovery-read-provider/README.md) | function | 22 | `discovery.read_provider`: mix-up, plain http, no PKCE |
| [session-session-error](session-session-error/README.md) | union | 4 | `session.SessionError` |
| [session-seal](session-seal/README.md) | function | 15 | `session.seal` |
| [session-open](session-open/README.md) | function | 15 | `session.open`: changed, re-keyed, replayed, old |
| [session-cookie-safe](session-cookie-safe/README.md) | function | 20 | `session.cookie_safe` |
| [session-same-site](session-same-site/README.md) | union | 6 | `session.SameSite` |
| [session-set-cookie](session-set-cookie/README.md) | function | 14 | `session.set_cookie`: safe defaults and its contracts |
| [session-clear-cookie](session-clear-cookie/README.md) | function | 5 | `session.clear_cookie` |
| [session-cookies](session-cookies/README.md) | function | 10 | `session.cookies` |
| [apikey-new-key-type](apikey-new-key-type/README.md) | type | 4 | `apikey.NewKey` (the folder name differs from `new_key`'s) |
| [apikey-new-key](apikey-new-key/README.md) | function | 11 | `apikey.new_key` |
| [apikey-check](apikey-check/README.md) | function | 13 | `apikey.check` |
| [passkey-creation-options](passkey-creation-options/README.md) | function | 1 | `passkey.creation_options`: what the browser gets |
| [passkey-expected](passkey-expected/README.md) | type | 1 | `passkey.Expected`: HTTPS origins only |
| [webhook-verify](webhook-verify/README.md) | function | 6 | `webhook.verify`: the published sample, replays refused |
| [webhook-target-ok](webhook-target-ok/README.md) | function | 14 | `webhook.target_ok`: addresses on the sender's own network refused |

## Open questions

Each is left out of the cases until the package's README or the guide answers it.

1. **A token without `kid`.** With one key, `jwt.verify` takes it (the code does); with several, it refuses with `UnknownKey`. Neither is documented.
2. **`Malformed` reasons** that only the code gives: `"exp is missing"`, `"sub is missing"`, `"the signature is not base64url"`, `"a part is not text"`. Are they part of the contract, like the reasons in `part`'s examples?
3. **`with` on a `jwt.Key` outside its module.** Kavach 10.1 says a record with a private field is made only in its module; does `key with { kid: … }` count as making one?
4. **Printing a `jwt.Key`.** Does `print(key)` show the private `secret signing` field as `<secret>`, or leave it out?
5. **`session.open` and long text.** The code refuses text over 8,192 characters with `Malformed`; the README doesn't say.
6. **`oidc.same_state("", "")`** is `true` (`crypto.equal` of two empty texts). Should an empty kept state ever match?
7. **An empty expected nonce.** `oidc.check_id_token(…, nonce: "", …)` is refused with `WrongNonce` by the code; not documented.
8. **An authorize endpoint with a query string.** `oidc.start` joins its own query with `&` (the code); not documented.
9. **Other skipped keys.** `jwk.read_set`'s reasons for a key without `x`, `y`, `n` or `e`, a bad exponent, or an unsupported kind are only in the code.
10. **`auth.format_version`.** How does a later format read values sealed or signed under version 1?
11. **`session.cookies` and a piece without `=`.** The code skips it; not documented.
12. **Error codes** (Kavach 13.6): the cases use `private` for naming a `pub` (not `pub(out)`) name of another package (`jwt.max_len`, `apikey.hash_of`) and for a `jwt.Key` literal outside its module. 13.6 names `private` for "a private name used outside its module"; confirm it covers both.
