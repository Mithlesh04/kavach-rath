# rath.App.limits

`app.limits(limits: ServeLimits) -> App<S>` gives the app Kavach's `ServeLimits` (header and body sizes, time-outs, counts) for every client of the server `run` starts. Every field has a safe default, so an app is protected without it. Documented in the [rath README](../../../../packages/rath/README.md), [guide 5](../../../../docs/guide/05-security.md#what-you-get-without-writing-anything) and Kavach's spec 14.11. Its effect, a 413 or 431 from the server, shows only under `run`; `handle` answers one request with no server, so these cases check only that the limits are taken (see Open questions).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-limits-kept-handle-unchanged](basic-limits-kept-handle-unchanged.kav) | basic | positive | An app with limits answers through `handle` |
| n/a | forms | | a method with one form |
| [inputs-forms-of-limits.cases.toml](inputs-forms-of-limits.cases.toml) | inputs | positive, 5 rows | Defaults, one field, a variable, `with`, `follow_trace: false` |
| n/a | chain | | `limits` gives the app; every case chains it |
| [misuse-limits-as-a-number](misuse-limits-as-a-number.kav) | misuse | negative | A number where `ServeLimits` goes |
| [misuse-field-misnamed](misuse-field-misnamed.kav) | misuse | negative | A field `ServeLimits` doesn't have |
| n/a | edges | | the limits act only in the server `run` starts (Open questions) |
| n/a | fails | | `limits` can't fail; a request past a limit is refused by the server (Open questions) |
| n/a | places | | no capability; `run`, which uses `Net`, is where the limits act |
| n/a | stages | | no `require`; the same at every stage |
