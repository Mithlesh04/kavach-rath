# rath.audit.Finding

`audit.Finding { route: String, problem: String }` is something Rath's security audit found: the route (`GET /orders/:id`) and what is wrong. `audit.run` and `App.audit()` give a list of them; an app's test asserts the list is empty. Documented in [audit.kav](../../../../packages/rath/src/audit.kav), [guide 8](../../../../docs/guide/08-testing.md#a-security-audit-in-one-line) and the [package README](../../../../packages/rath/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-finding](basic-a-finding.kav) | basic | positive | Made and read |
| [forms-literal-and-printed](forms-literal-and-printed.kav) | forms | positive | Fields in either order; its printed form |
| [forms-from-an-audit-run](forms-from-an-audit-run.kav) | forms | positive | Made by `audit.run` |
| n/a | layout | | Made by the tool from other cases |
| [edges-empty-texts](edges-empty-texts.kav) | edges | positive | Empty texts, and equality |
| [misuse-missing-problem](misuse-missing-problem.kav) | misuse | negative | A field left out |
| [misuse-a-field-it-has-not](misuse-a-field-it-has-not.kav) | misuse | negative | A field it doesn't have |
| n/a | attack | | A plain record: the audit's attacks are in [audit-run](../audit-run/README.md) |
