# auth.session.seal

`session.seal(secret key: Bytes, purpose: String, value: Bytes, expires: Int) -> String ! CryptoError`: `value` sealed with AES-256-GCM under `key` (from `crypto.aes_key()`) for the cookie named `purpose`, good until `expires` (seconds since 1970), as cookie-safe text. The browser can neither read nor change it, and it can't be replayed in another cookie. `require expires >= 0`. Documented in [the auth README](../../../../packages/auth/README.md#sealed-session-cookies-authsession), [guide 5](../../../../docs/guide/05-security.md#sessions-in-a-cookie) and [packages/auth/src/session.kav](../../../../packages/auth/src/session.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-seal-then-open](basic-seal-then-open.kav) | basic | positive | cookie-safe, opens again |
| n/a | forms | | one function form |
| n/a | layout | | made by the tool from other cases |
| [inputs-a-json-value](inputs-a-json-value.kav) | inputs | positive | a JSON text's bytes |
| n/a | types | | takes `Bytes`, `String`, `Int`; gives `String` |
| n/a | nest | | covered by chain |
| [chain-into-set-cookie](chain-into-set-cookie.kav) | chain | positive | inside `set_cookie` |
| n/a | places | | pure, no capability |
| [edges-values-and-times.cases.toml](edges-values-and-times.cases.toml) | edges | positive, failure; 6 rows | empty, one byte, 4 KB; expiry 0, the last second, the second it ends |
| [edges-new-text-each-time](edges-new-text-each-time.kav) | edges | positive | two seals differ, both open |
| [misuse-without-try](misuse-without-try.kav) | misuse | negative | the error left unhandled |
| [misuse-text-for-the-value](misuse-text-for-the-value.kav) | misuse | negative | a `String` value |
| [fails-a-key-of-the-wrong-size](fails-a-key-of-the-wrong-size.kav) | fails | failure | `BadKey` |
| n/a | attack | | the attacks on a sealed value are `open`'s |
| n/a | recipes | | the sign-in recipe is under `oidc-check-id-token`; `rath.session_cookie` under `rath/` |
| [stages-a-time-before-1970-known-while-compiling](stages-a-time-before-1970-known-while-compiling.kav) | stages | negative | `-1` written: `always-fails` |
| [stages-a-time-before-1970-worked-out-while-running](stages-a-time-before-1970-worked-out-while-running.kav) | stages | failure | the same, worked out: a panic |
