# auth.passkey.Expected

`Expected(challenge, origin, site, verified: true)`: what a passkey's response must match ([decision 0019](../../../../docs/decisions/0019-passkeys.md)). Its invariant: a challenge, an `https://` origin and a site.

| Case | Category | Check | About |
|---|---|---|---|
| [misuse-plain-http-origin](misuse-plain-http-origin.kav) | misuse | negative | `http://` breaks the invariant |
| n/a | places | | pure; no capability |
