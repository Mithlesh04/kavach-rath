# rath.sso.verified

`sso.verified(id_token, keys, provider, client_id, nonce, now_ms) -> jwt.Claims ! OidcError uses Net` gives the claims of an ID token checked with the provider's keys: its signature (the algorithm from the key), issuer, audience, expiry and nonce. When it names a key the set doesn't have, the keys are fetched again (at most once a minute) and it is checked once more. `require now_ms >= 0 and now_ms <= 253_402_300_799_999`. The sign-in callback calls it. Documented in [sso.kav](../../../../packages/rath/src/sso.kav), [decision 0011](../../../../docs/decisions/0011-single-sign-on-in-the-framework.md) and [guide 5](../../../../docs/guide/05-security.md#single-sign-on). The cases sign tokens themselves and serve a fake provider (`Needs: net`).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-good-id-token](basic-a-good-id-token.kav) | basic | positive | A good token's `sub` |
| n/a | forms | | A function: one way to call it |
| n/a | layout | | Made by the tool from other cases |
| n/a | inputs | | Its inputs' values are the attack rows |
| n/a | nest | | The chain case uses it inside one expression |
| [chain-the-users-audience](chain-the-users-audience.kav) | chain | positive | `aud` joined |
| [places-in-a-test-block](places-in-a-test-block.kav) | places | positive | In a `test` that uses `Net` |
| n/a | places (task, handler) | | Shown for [sso-connect](../sso-connect/README.md) and [signon-finish](../signon-finish/README.md) |
| [edges-a-rotated-key](edges-a-rotated-key.kav) | edges | positive, failure | A new key: refused within the minute, accepted after |
| [misuse-without-uses-net](misuse-without-uses-net.kav) | misuse | negative | A `pub fn` with no `uses Net` |
| [misuse-negative-now](misuse-negative-now.kav) | misuse | negative | A literal moment before 0 (kavach 7.7) |
| n/a | fails | | Each refusal is an attack row |
| [attack-bad-id-tokens.cases.toml](attack-bad-id-tokens.cases.toml) | attack | failure, 10 rows | Expired, not yet valid, other issuer, other client, other nonce, no nonce, unknown key, forged signature, `HS256` confusion, not a token |
