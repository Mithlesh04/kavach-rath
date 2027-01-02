---
title: "0018. Webhooks, both ways"
nav_order: 18
parent: Decisions
---

{% raw %}
# 0018. Webhooks, both ways

- **Status:** Accepted
- **Date:** 2026-12-31

## Context

Services tell each other about events with webhooks: an HTTP `POST` to an address the receiver gave. Both sides are easy to get wrong:

- **A receiver** must know the request came from the sender. Without a signature check, anyone can post "payment received". Without a time window, a recorded request can be sent again later (a replay). A signature compared with `==` leaks, byte by byte, through timing.
- **A sender** posts to addresses its users type in. Without a check, a user can give `http://169.254.169.254/` or `http://10.0.0.5/admin` and make the sender call its own network (server-side request forgery, SSRF).

There is a common format, [Standard Webhooks](https://www.standardwebhooks.com/): `webhook-id`, `webhook-timestamp` and `webhook-signature` (HMAC-SHA-256, base64), with `whsec_` secrets. GitHub and Stripe use formats of their own.

A webhook route is public: the sender has no user to sign in. But Rath counts requests to public `POST` routes as attempts, 30 a minute per address ([decision 0015](0015-production-defaults.html)), and one sender can send more than that.

## Decision

**In `auth`, a module `auth.webhook`, pure:**

- `new_secret()` makes a `whsec_` secret; `key_of(text)` reads one.
- `headers(key, id, timestamp, body)` signs a delivery; `sign` gives the signature alone.
- `verify(r, key, now)` checks a Standard Webhooks request, and gives its message id. The timestamp must be within five minutes of `now`. The signatures are compared in constant time, and several, space-separated, are accepted while a secret is rotated.
- `verify_github(r, key)` and `verify_stripe(r, key, now)` check those formats.
- `target_ok(url)` says whether an address may be sent to: `https://` only, no user name in it, and no host of the sender's own network (`localhost`, `.local`, `.internal`, private, loopback, link-local and shared IPv4 addresses, IPv6 written out, numbers that aren't plain dotted addresses).

**In `rath`, `app.webhook(pattern, check, handler)`:** a public `POST` route whose `check` proves the sender:

```kavach
app.webhook("/hooks/payments", r => try webhook.verify(r, key, time.now_ms() / 1_000), on_payment)
```

Its requests aren't counted as attempts. A request `check` refuses gets 401, and is counted, so forging signatures is limited like guessing passwords.

**Sending goes through `jobs`:** a job per delivery, whose id is the `webhook-id`, so it stays the same on every retry, and the receiver can drop repeats. The job posts without following redirects. [Guide chapter 13](../guide/13-webhooks.html) shows the handler. No new package: the two pieces are a signature and a job.

## Rejected

- **A `webhooks` package with its own queue and delivery.** `jobs` already retries with backoff, keeps jobs in the app's database, and runs them once per slot across instances. A second queue would repeat it.
- **Checking where a host name resolves.** Kavach can't yet look up a name's addresses before connecting, and checking first and connecting after leaves a gap that DNS rebinding uses. `target_ok` checks what the address says. The rest is asked of Kavach ([kavach-needs.md](https://github.com/Mithlesh04/kavach-rath/blob/main/docs/kavach-needs.md)): connecting only to addresses that a check allows.
- **Dropping repeats in Rath.** It needs storage that every instance shares. The app has it, its database, so the handler drops repeats by message id (a unique key).

## Consequences

- A receiver writes one line per sender, and gets the replay window and constant-time checks without thinking about them.
- `Entry` has a new field, `webhook`.
- A host name that resolves to a private address isn't refused yet. Until Kavach can check the address it connects to, a sender should also block those addresses in its network (egress rules).

{% endraw %}
