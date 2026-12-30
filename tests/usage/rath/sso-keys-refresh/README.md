# rath.sso.Keys.refresh

`keys.refresh(now_ms: Int) -> Bool ! SsoError uses Net` fetches the provider's keys again, unless that was done less than a minute before `now_ms`, and gives whether it did. So a slow provider can't slow every sign-in, and a rotated key is still found. `require now_ms >= 0 and now_ms <= 253_402_300_799_999`. `sso.verified` calls it when a token names a key the set doesn't have. Documented in [sso.kav](../../../../packages/rath/src/sso.kav), [decision 0011](../../../../docs/decisions/0011-single-sign-on-in-the-framework.md) and [guide 5](../../../../docs/guide/05-security.md#single-sign-on). The cases serve a fake provider (`Needs: net`).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-minute-later](basic-a-minute-later.kav) | basic | positive | A minute later: fetched |
| n/a | forms | | A method: one way to call it |
| n/a | layout | | Made by the tool from other cases |
| n/a | inputs | | Only a moment; its values are the edges |
| n/a | nest, chain | | It gives a `Bool` |
| [places-in-a-task](places-in-a-task.kav) | places | positive | In a spawned task |
| n/a | places (test, handler) | | A `test` and a handler are shown for [sso-connect](../sso-connect/README.md) and [sso-verified](../sso-verified/README.md) |
| [edges-once-a-minute.cases.toml](edges-once-a-minute.cases.toml) | edges | positive, 4 rows | 0, 59 999, 60 000 and 60 001 ms: under, at and past the limit |
| [edges-twice-in-a-row](edges-twice-in-a-row.kav) | edges | positive | A second refresh right away |
| [misuse-without-catch](misuse-without-catch.kav) | misuse | negative | No `try` or `catch` |
| [misuse-without-uses-net](misuse-without-uses-net.kav) | misuse | negative | A `pub fn` with no `uses Net` |
| n/a | fails | | Needs a provider that stops answering mid-run; see the open question |
