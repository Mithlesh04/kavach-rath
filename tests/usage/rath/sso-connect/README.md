# rath.sso.connect

`sso.connect(issuer: String, now_ms: Int) -> Connected ! SsoError uses Net` reads the provider's discovery document at `<issuer>/.well-known/openid-configuration` and fetches its keys, at start, so a provider that can't be reached stops the start. The issuer in the document must be the one asked for, exactly (the "mix-up" attack), and its endpoints https (or plain http to this machine). `require now_ms >= 0 and now_ms <= 253_402_300_799_999`. Documented in [sso.kav](../../../../packages/rath/src/sso.kav), [decision 0011](../../../../docs/decisions/0011-single-sign-on-in-the-framework.md) and [guide 5](../../../../docs/guide/05-security.md#single-sign-on). Each case serves a fake provider on a local port (the fixture `rath_provider`), so it says `Needs: net`.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-connect-at-start](basic-connect-at-start.kav) | basic | positive | Issuer, endpoints and keys read |
| n/a | forms | | A function: one way to call it |
| n/a | layout | | Made by the tool from other cases |
| n/a | inputs | | The issuer is always text; its exact form is an edge |
| n/a | nest | | The chain case uses its result inside one expression |
| [chain-provider-endpoints](chain-provider-endpoints.kav) | chain | positive | The key-set address off the result |
| [places-in-a-task](places-in-a-task.kav) | places | positive | In a spawned task |
| [places-in-a-test-block](places-in-a-test-block.kav) | places | positive | In a `test` that uses `Net` |
| n/a | places (handler) | | It runs at start, never per request: decision 0011 |
| [edges-issuer-with-a-trailing-slash](edges-issuer-with-a-trailing-slash.kav) | edges | positive | The issuer is checked exactly |
| [misuse-without-uses-net](misuse-without-uses-net.kav) | misuse | negative | A `pub fn` with no `uses Net` |
| [misuse-without-try](misuse-without-try.kav) | misuse | negative | No `try` or `catch` |
| [misuse-negative-now](misuse-negative-now.kav) | misuse | negative | A literal moment before 0 (kavach 7.7) |
| [fails-no-discovery-document](fails-no-discovery-document.kav) | fails | failure | 404: `Refused(what: "discovery", status: 404)` |
| [attack-another-issuer](attack-another-issuer.kav) | attack | positive | A document naming another issuer is refused |
| [attack-plain-http-endpoints](attack-plain-http-endpoints.kav) | attack | positive | Plain-http endpoints elsewhere are refused |
| n/a | stages | | No compile-time value changes its result past the misuse case |
