---
title: "0019. Passkeys"
nav_order: 19
parent: Decisions
---

{% raw %}
# 0019. Passkeys

- **Status:** Accepted
- **Date:** 2026-12-31

## Context

Passwords get guessed, reused and typed into fake sites. Passkeys (WebAuthn) replace them: the user's device keeps a key for one site, unlocked by a fingerprint, a face or a PIN, and signs a challenge from the server. A passkey made for `example.com` can't sign for a look-alike site.

A server checks two kinds of response: a registration (`navigator.credentials.create`) and a sign-in (`navigator.credentials.get`). Libraries in other languages parse the registration's attestation object, which is CBOR, to find the public key. Browsers now also give the key directly: `credential.toJSON()` carries it as SPKI (`response.publicKey`) with its algorithm.

A second step with codes from an app (TOTP, RFC 6238) uses HMAC-SHA-1 in every common authenticator app. Kavach's `std.crypto` has HMAC-SHA-256 but not HMAC-SHA-1, and Rath never writes cryptography by hand.

## Decision

**A module `auth.passkey`, pure:**

- `challenge()`, `creation_options(site, site_name, user_id, user_name, challenge, existing:)` and `request_options(site, challenge, allowed:)` make what the browser needs. The options are in the JSON form that `PublicKeyCredential.parseCreationOptionsFromJSON` and `parseRequestOptionsFromJSON` read.
- `register(credential, expected) -> Passkey` checks a registration's `toJSON()` form. It reads the key from `publicKey` (SPKI), so no CBOR is parsed. It checks the credential id against the authenticator data.
- `sign_in(credential, passkey, expected) -> Int` checks a sign-in and gives the new sign count.
- `Expected(challenge, origin, site, verified: true)` is what a response must match. By default, the user must have unlocked the key, not only touched it.
- Algorithms: Ed25519 (`-8`), ES256 (`-7`) and RS256 (`-257`, Windows Hello). ES256's DER signature is read into the form `crypto.p256_verify` takes.
- Attestation is `"none"`: the server doesn't ask which device made the key.
- `challenge_of(credential)` reads which challenge a response answers, so the server can take it from its store once.

**The app keeps the state:** the challenges it sent (each used once, for a few minutes), and each user's passkeys. [Guide chapter 14](../guide/14-passkeys.html) shows the four routes, and how the user is then signed in with a session cookie.

**TOTP waits** for HMAC-SHA-1 in Kavach (K52 in [kavach-needs.md](https://github.com/Mithlesh04/kavach-rath/blob/main/docs/kavach-needs.md)).

```kavach
const made = try passkey.register(credential, Expected(challenge: c, origin: "https://example.com", site: "example.com"))
```

## Rejected

- **Parsing the attestation object (CBOR).** It needs a CBOR reader and COSE keys, for browsers that all give the SPKI form now. If an old browser must be supported, the reader can be added then.
- **Attestation checks.** They need each vendor's root certificates and their updates. Few sites need to know the device's maker.
- **A passkey store in Rath.** The challenges and passkeys belong in the app's database, which every instance shares. The guide shows the shape.
- **TOTP with HMAC-SHA-256.** Many authenticator apps ignore the algorithm and use SHA-1, so codes wouldn't match.

## Consequences

- An app can offer passkeys with four routes, and never handles a password.
- A browser that doesn't give `publicKey` in `toJSON()` can't register a passkey until CBOR is read.
- The checks are tested with a stand-in device. Keys and signatures from Python's `cryptography` package check the SPKI and DER reading for all three algorithms. A trial with real browsers and devices is still to do.

{% endraw %}
