# rath.swagger.policy

`swagger.policy` is the content security policy of the API docs page: it may load only its own setup script and the pinned Swagger UI files from `cdn.jsdelivr.net`, call back to this API only, run no inline script, and be framed by no page. `swagger.page` sends it. Documented in [swagger.kav](../../../../packages/rath/src/swagger.kav), [guide 4](../../../../docs/guide/04-api-docs.md#safety-of-the-docs-page) and [decision 0005](../../../../docs/decisions/0005-api-docs-from-types.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-the-policy](basic-the-policy.kav) | basic | positive | Its whole text |
| n/a | forms | | A constant: one way to name it |
| [nest-the-pages-header](nest-the-pages-header.kav) | nest | positive | The page's header is this constant |
| [edges-directives.cases.toml](edges-directives.cases.toml) | edges | positive, 6 rows | Each directive that keeps the page safe |
| [misuse-change-it](misuse-change-it.kav) | misuse | negative | Given a new value |
| [attack-no-inline-script](attack-no-inline-script.kav) | attack | positive | No `'unsafe-inline'` or `'unsafe-eval'` for scripts |
