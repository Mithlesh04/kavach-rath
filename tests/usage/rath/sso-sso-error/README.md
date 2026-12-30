# rath.sso.SsoError

`sso.SsoError = Unreachable(what: String) | Refused(what: String, status: Int) | BadAnswer(what: String, reason: String)` is why a call to the identity provider failed: `what` names the call (`discovery`, `keys`, `token`). It is never shown to the browser: a failed sign-in is a plain 401, and the reason goes to the log. Documented in [sso.kav](../../../../packages/rath/src/sso.kav) and [decision 0011](../../../../docs/decisions/0011-single-sign-on-in-the-framework.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-why-a-call-failed](basic-why-a-call-failed.kav) | basic | positive | Every variant in a `match` |
| [forms-printed](forms-printed.kav) | forms | positive | Made through the module; printed |
| n/a | layout | | Made by the tool from other cases |
| [edges-compared](edges-compared.kav) | edges | positive | Equality counts the status |
| [misuse-match-misses-a-variant](misuse-match-misses-a-variant.kav) | misuse | negative | A `match` without `BadAnswer` |
| [misuse-refused-without-status](misuse-refused-without-status.kav) | misuse | negative | `Refused` without its status |
| n/a | attack | | It is never shown to a browser: see [signon-finish](../signon-finish/README.md) |
