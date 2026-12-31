# auth.session.open

`session.open(secret key: Bytes, purpose: String, text: String, now: Int) -> Bytes ! SessionError`: the value inside `text`, sealed with `key` for `purpose`, at time `now`. A changed value or another key is `Tampered`, a value sealed for another cookie `WrongPurpose`, an old one `Expired`, text that isn't a sealed value `Malformed`. Documented in [the auth README](../../../../packages/auth/README.md#sealed-session-cookies-authsession) and [packages/auth/src/session.kav](../../../../packages/auth/src/session.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-same-key-and-purpose](basic-same-key-and-purpose.kav) | basic | positive | the value back |
| n/a | forms | | one function form |
| n/a | layout | | made by the tool from other cases |
| [inputs-from-a-cookie-header](inputs-from-a-cookie-header.kav) | inputs | positive | the text from `cookies(…)` |
| n/a | types | | takes `Bytes`, `String`, `Int`; gives `Bytes` |
| n/a | nest | | covered by chain |
| [chain-the-text-inside](chain-the-text-inside.kav) | chain | positive | `.text()`, then `split` |
| n/a | places | | pure, no capability |
| [edges-expiry.cases.toml](edges-expiry.cases.toml) | edges | positive, failure; 5 rows | before, at and after the expiry |
| [edges-text-too-long](edges-text-too-long.kav) | edges | positive | over 8,192 characters: `Malformed` |
| [misuse-without-try](misuse-without-try.kav) | misuse | negative | the error left unhandled |
| [misuse-text-for-the-key](misuse-text-for-the-key.kav) | misuse | negative | a password instead of the key |
| n/a | fails | | every refusal is an attack or edges row |
| [attack-changed-or-replayed.cases.toml](attack-changed-or-replayed.cases.toml) | attack | positive, 4 rows | changed, another key, another cookie, expired |
| [attack-not-a-sealed-value](attack-not-a-sealed-value.kav) | attack | positive | text that isn't base64 |
| n/a | recipes | | the sign-in recipe is under `oidc-check-id-token` |
| n/a | stages | | no `require` |
