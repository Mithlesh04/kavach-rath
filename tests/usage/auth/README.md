# auth

Usage cases for the [auth package](../../../packages/auth/README.md): signed tokens (`auth.jwt`), identity providers' key sets (`auth.jwk`), single sign-on (`auth.oidc`, `auth.discovery`), sealed session cookies (`auth.session`), API keys (`auth.apikey`). The package is pure: no case needs a capability, the network or the real clock. Times are fixed numbers (seconds since 1970) and keys are made fresh for each run, so no case prints a token, a key or a secret. Security items have `attack` cases: `alg: none`, algorithm confusion, keys named in the token, changed claims, other signers, expired and replayed tokens and cookies, mix-up attacks, login CSRF, cookie injection.

Cases count hand-written files plus table rows; a matrix counts once.

| Item | Kind | Cases | About |
|---|---|---|---|
| [format-version](format-version/README.md) | constant | 4 | `auth.format_version` |
| [jwt-algorithm](jwt-algorithm/README.md) | union | 5 | `jwt.Algorithm`: EdDSA, ES256, HS256, RS256, PS256 |
| [jwt-key](jwt-key/README.md) | type | 12 | `jwt.Key`: a key with its id, made only by the module |
| [jwt-claims](jwt-claims/README.md) | type | 7 | `jwt.Claims`: what a token says |
| [jwt-check](jwt-check/README.md) | type | 14 | `jwt.Check`: issuer, audience, time, leeway |
| [jwt-jwt-error](jwt-jwt-error/README.md) | union | 4 | `jwt.JwtError`: why a token is refused |
| [jwt-ed25519-key](jwt-ed25519-key/README.md) | function | 8 | `jwt.ed25519_key` |
| [jwt-es256-key](jwt-es256-key/README.md) | function | 6 | `jwt.es256_key` |
| [jwt-public-key](jwt-public-key/README.md) | function | 8 | `jwt.public_key`: a key that only checks |
| [jwt-rsa-key](jwt-rsa-key/README.md) | function | 13 | `jwt.rsa_key`: 2048 to 8192 bits |
| [jwt-hs256-key](jwt-hs256-key/README.md) | function | 12 | `jwt.hs256_key`: 32 bytes at least |
| [jwt-sign](jwt-sign/README.md) | function | 11 | `jwt.sign` |
| [jwt-verify](jwt-verify/README.md) | function | 56 | `jwt.verify`: every check and attack |
| [jwk-jwk-error](jwk-jwk-error/README.md) | union | 4 | `jwk.JwkError` |
| [jwk-key-set](jwk-key-set/README.md) | type | 4 | `jwk.KeySet` |
| [jwk-read-set](jwk-read-set/README.md) | function | 25 | `jwk.read_set`: a provider's keys |
| [oidc-sign-in](oidc-sign-in/README.md) | type | 4 | `oidc.SignIn` |
| [oidc-oidc-error](oidc-oidc-error/README.md) | union | 4 | `oidc.OidcError` |
| [oidc-challenge-of](oidc-challenge-of/README.md) | function | 6 | `oidc.challenge_of`: PKCE |
| [oidc-start](oidc-start/README.md) | function | 17 | `oidc.start`: the sign-in URL |
| [oidc-same-state](oidc-same-state/README.md) | function | 11 | `oidc.same_state`: login CSRF |
| [oidc-token-form](oidc-token-form/README.md) | function | 6 | `oidc.token_form`: the code exchange |
| [oidc-check-id-token](oidc-check-id-token/README.md) | function | 13 | `oidc.check_id_token`, and a whole sign-in |
| [discovery-provider](discovery-provider/README.md) | type | 4 | `discovery.Provider` |
| [discovery-discovery-error](discovery-discovery-error/README.md) | union | 4 | `discovery.DiscoveryError` |
| [discovery-well-known](discovery-well-known/README.md) | function | 7 | `discovery.well_known` |
| [discovery-secure-url](discovery-secure-url/README.md) | function | 15 | `discovery.secure_url` |
| [discovery-read-provider](discovery-read-provider/README.md) | function | 22 | `discovery.read_provider`: mix-up, plain http, no PKCE |
| [session-session-error](session-session-error/README.md) | union | 4 | `session.SessionError` |
| [session-seal](session-seal/README.md) | function | 15 | `session.seal` |
| [session-open](session-open/README.md) | function | 16 | `session.open`: changed, re-keyed, replayed, old |
| [session-cookie-safe](session-cookie-safe/README.md) | function | 20 | `session.cookie_safe` |
| [session-same-site](session-same-site/README.md) | union | 6 | `session.SameSite` |
| [session-set-cookie](session-set-cookie/README.md) | function | 14 | `session.set_cookie`: safe defaults and its contracts |
| [session-clear-cookie](session-clear-cookie/README.md) | function | 5 | `session.clear_cookie` |
| [session-cookies](session-cookies/README.md) | function | 12 | `session.cookies` |
| [apikey-new-key-type](apikey-new-key-type/README.md) | type | 4 | `apikey.NewKey` (the folder name differs from `new_key`'s) |
| [apikey-new-key](apikey-new-key/README.md) | function | 11 | `apikey.new_key` |
| [apikey-check](apikey-check/README.md) | function | 13 | `apikey.check` |
| [passkey-creation-options](passkey-creation-options/README.md) | function | 1 | `passkey.creation_options`: what the browser gets |
| [passkey-expected](passkey-expected/README.md) | type | 1 | `passkey.Expected`: HTTPS origins only |
| [webhook-verify](webhook-verify/README.md) | function | 6 | `webhook.verify`: the published sample, replays refused |
| [webhook-target-ok](webhook-target-ok/README.md) | function | 14 | `webhook.target_ok`: addresses on the sender's own network refused |

## Open questions

Answered 2027-01-01 in the [package README](../../../packages/auth/README.md#details), each with a case: a token without `kid` ([jwt-verify/edges-a-token-without-kid](jwt-verify/edges-a-token-without-kid.kav)), `Malformed`'s reasons (for people: match the variant), `with` and printing on a `jwt.Key` ([jwt-key/edges-printed-and-changed](jwt-key/edges-printed-and-changed.kav)), `session.open`'s 8,192 characters ([session-open/edges-text-too-long](session-open/edges-text-too-long.kav)), an empty state, now refused by `same_state` ([oidc-same-state/edges-near-misses](oidc-same-state/edges-near-misses.cases.toml)), an empty nonce ([oidc-check-id-token/edges-an-empty-expected-nonce](oidc-check-id-token/edges-an-empty-expected-nonce.kav)), an endpoint's own query ([oidc-start/edges-an-endpoint-with-a-query](oidc-start/edges-an-endpoint-with-a-query.kav)), every skip reason of `jwk.read_set` ([jwk-read-set/edges-skipped-keys](jwk-read-set/edges-skipped-keys.cases.toml)), how a later format reads version 1, and pieces without `=` ([session-cookies/inputs-headers](session-cookies/inputs-headers.cases.toml)). The error code `private` covers both uses, as Kavach 13.6 says: a private name used outside its module, and a record with a private field made there. None are left.
