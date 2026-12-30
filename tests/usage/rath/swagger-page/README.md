# rath.swagger.page

`swagger.page(title: String, setup_path: String) -> Response` is the API docs page: Swagger UI 5.17.14 loaded from `cdn.jsdelivr.net` with integrity hashes, its setup from the script at `setup_path`, the title escaped for HTML, sent with [`swagger.policy`](../swagger-policy/README.md) as its content policy. It runs no inline script. `app.docs(path)` serves it at `path`. Documented in [swagger.kav](../../../../packages/rath/src/swagger.kav), [guide 4](../../../../docs/guide/04-api-docs.md#safety-of-the-docs-page) and [decision 0005](../../../../docs/decisions/0005-api-docs-from-types.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-the-docs-page](basic-the-docs-page.kav) | basic | positive | Status, type, policy, caching |
| n/a | forms | | A function: one way to call it |
| n/a | layout | | Made by the tool from other cases |
| [inputs-title-and-setup-path](inputs-title-and-setup-path.kav) | inputs | positive | From variables |
| n/a | types | | Takes text only |
| n/a | nest | | The chain case uses it inside one expression |
| [chain-body-to-lines](chain-body-to-lines.kav) | chain | positive | Body, text, lines |
| n/a | places | | Pure: no capability, so no place differs |
| [edges-titles.cases.toml](edges-titles.cases.toml) | edges | positive, 4 rows | Empty, Unicode, `<>` and `&` titles |
| [misuse-title-left-out](misuse-title-left-out.kav) | misuse | negative | An argument left out |
| n/a | fails | | It never fails |
| [attack-markup-in-the-title](attack-markup-in-the-title.kav) | attack | positive | A script tag in the title is escaped |
| [attack-no-inline-script](attack-no-inline-script.kav) | attack | positive | Only script files, pinned and hashed |
