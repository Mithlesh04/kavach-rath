# rath.App.trace

`app.trace(follow: Bool) -> App<S>` says whether a request continues its caller's W3C trace (`traceparent`), as services behind a gateway should, or starts a new one, the default since [decision 0015](../../../../docs/decisions/0015-production-defaults.md), so a client on the internet can't choose its trace id. `false` is the same as `ServeLimits(follow_trace: false)`. Documented in [guide 7](../../../../docs/guide/07-services.md#rules-to-follow-now), [guide 9](../../../../docs/guide/09-settings-and-data.md#logs-traces-and-metrics) and the [rath README](../../../../packages/rath/README.md).

The trace comes from Kavach's server, which `run` starts; `handle` alone runs no span. So the cases can check only that the setting is taken; whether a served request follows the caller is tested in `packages/rath/src/pipeline.test.kav` through a function cases can't reach (see Open questions).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-not-following](basic-not-following.kav) | basic | positive | `trace(follow: false)` is taken; the app answers |
| n/a | forms | | a method with one form |
| n/a | inputs | | one Bool; both values are rows of `edges-no-trace-outside-a-server` |
| n/a | chain | | `trace` gives the app; every case chains it |
| [edges-no-trace-outside-a-server.cases.toml](edges-no-trace-outside-a-server.cases.toml) | edges | positive, 2 rows | Outside a server, no trace either way |
| [misuse-follow-left-out](misuse-follow-left-out.kav) | misuse | negative | `trace()` without `follow` |
| [misuse-follow-as-text](misuse-follow-as-text.kav) | misuse | negative | Text where the Bool goes |
| n/a | fails | | `trace` can't fail; it sets a flag |
| n/a | attack | | a client picking its own trace id shows only through `run` (Open questions) |
| n/a | places | | no capability; called where the app is built |
| n/a | stages | | no `require`; the same at every stage |
