# rath.App.dev_errors

`app.dev_errors(on: Bool = true) -> App<S>` is for development: a handler's server error (5xx) comes back with its printed form as the problem's `detail`, and as a page to a browser. Secret fields still print as `<secret>`. `ctx.dev_errors()` says whether it is on, and `app.audit()` reports it, so it is turned on from a setting, never in code that ships. Documented in [guide 3](../../../../docs/guide/03-errors.md#seeing-server-errors-while-developing) and the [rath README](../../../../packages/rath/README.md). Without it, a 5xx answer carries only its code: see [app-handle](../app-handle/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-detail-shown](basic-detail-shown.kav) | basic | positive | A 500's detail is the error as it prints |
| n/a | forms | | a method with one form |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 5 rows | Default, `on: true`, `on: false`, from a variable |
| [inputs-browser-page](inputs-browser-page.kav) | inputs | positive | A browser gets an HTML page |
| n/a | chain | | `dev_errors` gives the app; every case chains it |
| [mix-audit-reports-it](mix-audit-reports-it.kav) | mix | positive | `audit()` names it while it is on |
| [edges-client-error-unchanged](edges-client-error-unchanged.kav) | edges | positive | A 404 gets no detail |
| [edges-secret-field-hidden](edges-secret-field-hidden.kav) | edges | positive | A secret field prints as `<secret>` |
| [misuse-on-as-text](misuse-on-as-text.kav) | misuse | negative | Text where the Bool goes |
| n/a | fails | | `dev_errors` can't fail; it sets a flag |
| n/a | attack | | it turns a protection off on purpose; the audit (`mix-audit-reports-it`) is the check |
| n/a | places | | no capability; called where the app is built |
| n/a | stages | | no `require`; the same at every stage |
