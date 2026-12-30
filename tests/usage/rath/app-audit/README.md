# rath.App.audit

`app.audit() -> [audit.Finding]` is Rath's security audit of a ready app: it sends the attacks a tester would try to every route through the app's own `handle`, and lists what came back wrong. It also reports `dev_errors` while it is on. A test asserts it is empty. Documented in [guide 8](../../../../docs/guide/08-testing.md#a-security-audit-in-one-line), [guide 3](../../../../docs/guide/03-errors.md#seeing-server-errors-while-developing) and the [rath README](../../../../packages/rath/README.md). The `Finding` type and `audit.run` belong to the audit module's own folders.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-good-app-is-clean](basic-good-app-is-clean.kav) | basic | positive | Routes and sign-in built the Rath way: no findings |
| n/a | forms | | a method with one form and no arguments |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 4 rows | The app it audits: a public typed sign-up, CORS with credentials, public and signed-in docs |
| [nest-in-a-condition](nest-in-a-condition.kav) | nest | positive | Inside an `if`, to stop a deploy |
| n/a | chain | | the findings' fields belong to `audit.Finding`; `nest` covers using the list |
| [edges-dev-errors-on](edges-dev-errors-on.kav) | edges | positive | `dev_errors()` on is reported |
| [edges-dev-errors-off](edges-dev-errors-off.kav) | edges | positive | `dev_errors(on: false)` is not |
| [edges-no-routes](edges-no-routes.kav) | edges | positive | An app with no routes: nothing found |
| [misuse-findings-as-a-number](misuse-findings-as-a-number.kav) | misuse | negative | The list kept as an `Int` |
| [recipes-audit-test](recipes-audit-test.kav) | recipes | positive | The one-line audit test of guide 8 |
| n/a | fails | | `audit` can't fail: what it finds is its result |
| n/a | attack | | `audit` sends the attacks itself; each attack Rath refuses has its own case in [app-handle](../app-handle/README.md) |
| n/a | places | | no capability |
| n/a | stages | | no `require`; it runs while running, through `handle` |
