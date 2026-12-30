# rath.Ctx.dev_errors

`ctx.dev_errors() -> Bool` says whether the app shows server errors to the caller: whether it was set up with `app.dev_errors()`. It takes nothing: only the app turns it on, from a setting. Documented in the [rath README](../../../../packages/rath/README.md) and [guide 3](../../../../docs/guide/03-errors.md#seeing-server-errors-while-developing). What the app then answers is in [app-dev-errors](../app-dev-errors/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-off-by-default](basic-off-by-default.kav) | basic | positive | `false` in an app without `dev_errors()` |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 5 rows | Left out, turned on, `on:` true or false, from an expression |
| [nest-detail-only-in-development](nest-detail-only-in-development.kav) | nest | positive | Inside an `if`, a hint only while developing |
| n/a | chain | | It gives a `Bool`; `nest` shows it used |
| [edges-from-context](edges-from-context.kav) | edges | positive | `rath.context` gives `false` |
| [misuse-turned-on-from-a-handler](misuse-turned-on-from-a-handler.kav) | misuse | negative | Given an argument, as if it could turn it on |
| n/a | fails | | It can't fail |
| n/a | attack | | It enforces nothing; `app.audit()` reports `dev_errors` ([app-audit](../app-audit/README.md)) |
