# client.internal_token

`client.internal_token(key: Key, audience: String, user: String, roles: [String], now: Int, seconds: Int = 60) -> String ! JwtError`: a short-lived token for calling the service `audience` on behalf of `user`, signed with this service's own `key`, whose `kid` is this service's name; issuer `client.internal_issuer`. `require seconds > 0 and seconds <= 300`, `require now >= 0 and now <= 253_402_300_799`. Documented in [the client README](../../../../packages/client/README.md), [guide 7](../../../../docs/guide/07-services.md#who-may-call), [design/services.md](../../../../docs/design/services.md) and [decision 0006](../../../../docs/decisions/0006-services-talk-over-mutual-tls.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-token-for-one-service](basic-a-token-for-one-service.kav) | basic | positive | checked by the callee with the caller's public key |
| n/a | forms | | named `seconds:` is in the edges table |
| n/a | layout | | made by the tool from other cases |
| n/a | inputs | | the lifetimes are edges rows; the rest are texts and a key |
| n/a | types | | takes `Key`, `String`s, `Int`s; gives `String` |
| n/a | nest | | covered by chain |
| [chain-into-a-target](chain-into-a-target.kav) | chain | positive | into `build`'s bearer token |
| n/a | places | | pure, no capability |
| [edges-lifetimes.cases.toml](edges-lifetimes.cases.toml) | edges | positive, failure; 6 rows | 1, 60 and 300 seconds, at their last second and past the leeway |
| [misuse-without-try](misuse-without-try.kav) | misuse | negative | the error left unhandled |
| [fails-a-key-that-only-checks](fails-a-key-that-only-checks.kav) | fails | failure | `CantSign` |
| [attack-misused-tokens.cases.toml](attack-misused-tokens.cases.toml) | attack | positive, 4 rows | another service, replayed, a key posing as billing, an unknown service |
| n/a | recipes | | `examples/08-orders-mesh` `peer.kav` is the recipe |
| [stages-a-lifetime-known-while-compiling](stages-a-lifetime-known-while-compiling.kav) | stages | negative | `seconds: 600` written: `always-fails` |
| [stages-a-lifetime-worked-out-while-running.cases.toml](stages-a-lifetime-worked-out-while-running.cases.toml) | stages | failure, 3 rows | 301, 0, -60 worked out: a panic |
