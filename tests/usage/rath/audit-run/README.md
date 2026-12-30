# rath.audit.run

`audit.run(routes: [Target], handle: fn(Request) -> Response) -> [Finding]` sends the attacks a tester would try to every route through `handle`, and lists what came back wrong: a route that needs sign-in but answers without credentials, an answer without the safety headers or a request id, a forged request id that comes back, a CORS preflight from any site that is allowed, a path trick that isn't refused, an unknown path that isn't a problem-details 404, and on public routes that take a body, a field the input doesn't have (`is_admin`) that is accepted. `App.audit()` calls it with the app's own routes. Documented in [audit.kav](../../../../packages/rath/src/audit.kav) and [guide 8](../../../../docs/guide/08-testing.md#a-security-audit-in-one-line).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-rath-app-is-clean](basic-a-rath-app-is-clean.kav) | basic | positive | A Rath app's public and signed-in routes: nothing found |
| n/a | forms | | A function: one way to call it |
| n/a | layout | | Made by the tool from other cases |
| [inputs-a-named-handler](inputs-a-named-handler.kav) | inputs | positive | A named function as `handle` |
| n/a | types | | Takes `[Target]` and one function type only |
| [nest-in-a-condition](nest-in-a-condition.kav) | nest | positive | Inside an `if` |
| [chain-routes-missing-a-header](chain-routes-missing-a-header.kav) | chain | positive | Filtered, mapped and joined |
| n/a | places | | Pure: no capability; its use in a `test` is the recipe |
| n/a | mix | | The attack cases mix it with apps and handlers |
| [edges-no-routes](edges-no-routes.kav) | edges | positive | No routes: only the path tricks and the unknown path |
| [misuse-handler-gives-text](misuse-handler-gives-text.kav) | misuse | negative | A handler that gives text |
| [misuse-routes-as-text](misuse-routes-as-text.kav) | misuse | negative | Routes as text |
| n/a | fails | | It never fails: what is wrong is in its result |
| [attack-flaws.cases.toml](attack-flaws.cases.toml) | attack | positive, 9 rows | Each flaw of a hand-made handler is reported |
| [attack-mass-assignment](attack-mass-assignment.kav) | attack | positive | A body with `is_admin` accepted is reported |
| [attack-a-typed-route-refuses-it](attack-a-typed-route-refuses-it.kav) | attack | positive | A typed route refuses it: nothing reported |
| [recipes-a-test-block](recipes-a-test-block.kav) | recipes | positive | The guide's `test` asserting an empty audit |
| n/a | stages | | No contract and no compile-time value changes its result |
