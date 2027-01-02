---
title: "14. Passkeys"
nav_order: 14
parent: Guide
---

{% raw %}
# 14. Passkeys

A passkey signs a user in with a key their phone or computer keeps, unlocked by a fingerprint, a face or a PIN. There is no password to guess, reuse or type into a fake site: a passkey signs only for the site it was made for. The design is in [decision 0019](../decisions/0019-passkeys.html); the checks are in `auth.passkey` ([auth](../api/auth.html)).

## How it goes

Adding a passkey, for a user who is signed in:

1. The browser asks your server for options: `passkey.creation_options(…)`, with a new challenge.
2. It calls `navigator.credentials.create(PublicKeyCredential.parseCreationOptionsFromJSON(options))`. The device asks for a fingerprint, a face or a PIN, and makes a key.
3. It sends `credential.toJSON()` back. `passkey.register(credential, expected)` checks it and gives a `Passkey`, which you keep with the user.

Signing in is the same with `passkey.request_options(…)`, `navigator.credentials.get` and `passkey.sign_in(credential, passkey, expected)`. Then sign the user in as usual, for example with a session cookie ([chapter 5](05-security.html)).

## The routes

```kavach
use std.json
use std.time
use auth.passkey
use auth.passkey.{Expected, Passkey}
use rath
use rath.{Access, ApiError, App, Ctx, NoInput, User}

const site = "example.com"
const origin = "https://example.com"

/// What the app keeps. With more than one instance, keep it in your
/// database instead.
type State {
    /// Challenges sent and not used yet, with when each expires (ms).
    challenges: Shared<{String: Int}>
    /// Passkeys by their id, and whose each is.
    passkeys: Shared<{String: Passkey}>
    owners: Shared<{String: String}>
    secret session_key: Bytes
}

/// The browser's `credential.toJSON()`.
type Credential {
    credential: Json
}

/// A new challenge, kept for five minutes.
fn issue(s: State) -> String uses Clock {
    const c = passkey.challenge()
    const until = time.now_ms() + 300_000
    s.challenges.update(all => {
        let kept = all
        kept[c] = until
        kept
    })
    c
}

/// The challenge a response answers, taken once: `none` when this server
/// didn't send it, it was used already, or it expired.
fn take(s: State, credential: Json) -> String? uses Clock {
    const c = passkey.challenge_of(credential) ?? return none
    const now = time.now_ms()
    const fresh = s.challenges.update_with(all => {
        let kept = all
        const until = kept.get(c) ?? 0
        kept.remove(c)
        (kept, until > now)
    })
    if fresh { c } else { none }
}

/// Options for registering a passkey, for the signed-in user.
fn start_adding(_: NoInput, ctx: Ctx<State>) -> Json ! ApiError uses Clock {
    passkey.creation_options(site, "Shop", ctx.user.id, ctx.user.id, issue(ctx.state))
}

/// Keeps the passkey the device made.
fn add(input: Credential, ctx: Ctx<State>) -> NoInput ! ApiError uses Clock {
    const c = take(ctx.state, input.credential) ?? fail ApiError.BadRequest(reason: "the challenge is unknown or used")
    const made = passkey.register(input.credential, Expected(challenge: c, origin: origin, site: site)) catch e => fail ApiError.BadRequest(reason: `{e}`)
    ctx.state.passkeys.update(all => {
        let kept = all
        kept[made.id] = made
        kept
    })
    ctx.state.owners.update(all => {
        let kept = all
        kept[made.id] = ctx.user.id
        kept
    })
    NoInput()
}

/// Options for signing in with a passkey.
fn start_sign_in(_: NoInput, ctx: Ctx<State>) -> Json ! ApiError uses Clock {
    passkey.request_options(site, issue(ctx.state))
}

/// Signs the user in with the session cookie, when the passkey signed.
fn sign_in(input: Credential, ctx: Ctx<State>) -> NoInput ! ApiError uses Clock {
    const c = take(ctx.state, input.credential) ?? fail ApiError.Unauthorized
    const id = input.credential["id"].text() ?? fail ApiError.Unauthorized
    const key = ctx.state.passkeys.get().get(id) ?? fail ApiError.Unauthorized
    const count = passkey.sign_in(input.credential, key, Expected(challenge: c, origin: origin, site: site)) catch _ => fail ApiError.Unauthorized
    ctx.state.passkeys.update(all => {
        let kept = all
        kept[id] = key with { sign_count: count }
        kept
    })
    const user = User(id: ctx.state.owners.get().get(id) ?? fail ApiError.Unauthorized)
    ctx.set_header("set-cookie", rath.session_cookie(ctx.state.session_key, user, 43_200) catch _ => fail ApiError.Unavailable)
    NoInput()
}

fn service(state: State) -> App<State> {
    rath.app(state)
        .auth_session(state.session_key)
        .post("/passkeys/options", start_adding)
        .post("/passkeys", add)
        .post("/sign-in/options", start_sign_in, access: Access.Public)
        .post("/sign-in", sign_in, access: Access.Public)
}
```

What to know about this sample:

- **Each challenge is used once.** `take` removes it as it reads it, so a recorded response can't sign in again. Keep challenges for a few minutes at most.
- **Keep the state in your database** when the app has more than one instance: the challenges, the passkeys and their owners. The `Shared` dicts here are for one instance.
- **`origin` and `site`** must be your real ones. The site is your domain (`example.com`); the origin is the page's address, `https://` and the host. A passkey made for one site is refused on any other, even a look-alike.
- **Store the sign count** after each sign-in. A count that goes back means the key was copied, and `sign_in` fails with `Cloned`. Many passkeys always send 0; then there is nothing to compare.
- The sign-in routes are public, so failed attempts are counted per address ([chapter 5](05-security.html)).

## What `register` and `sign_in` check

| Check | Refused with |
|---|---|
| The response is for this step (`webauthn.create` or `webauthn.get`) | `WrongType` |
| It answers the challenge you sent (compared in constant time) | `WrongChallenge` |
| It comes from your origin, not from a frame on another site | `WrongOrigin` |
| The key was made for your site | `WrongSite` |
| The user was there (touched the device) | `NotPresent` |
| The user unlocked the key (`Expected(verified: true)`, the default) | `NotVerified` |
| The signature is the passkey's (sign-in) | `BadSignature` |
| The key is ES256, Ed25519 or RS256 (Windows Hello) | `Unsupported` |
| The sign count didn't go back | `Cloned` |

## Not done yet

- **Codes from an app (TOTP)** as a second step need HMAC-SHA-1, which Kavach doesn't have yet (K52 in [kavach-needs.md](https://github.com/Mithlesh04/kavach-rath/blob/main/docs/kavach-needs.md)).
- **Attestation**, a proof of which device made the key, is not asked for. Most sites don't need it.

{% endraw %}
