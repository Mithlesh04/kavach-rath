# rath.swagger.setup

`swagger.setup(spec_path: String) -> Response` is the script that starts Swagger UI on the OpenAPI document at `spec_path`: served by Rath, not inline, so the page's policy stays strict, and with `persistAuthorization: false`, so tokens typed into the page stay in its memory only. `app.docs(path)` serves it at `path/setup.js`. Documented in [swagger.kav](../../../../packages/rath/src/swagger.kav), [guide 4](../../../../docs/guide/04-api-docs.md#safety-of-the-docs-page) and [decision 0005](../../../../docs/decisions/0005-api-docs-from-types.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-the-setup-script](basic-the-setup-script.kav) | basic | positive | Status, type, tokens not stored |
| n/a | forms | | A function: one way to call it |
| n/a | layout | | Made by the tool from other cases |
| [inputs-the-spec-path](inputs-the-spec-path.kav) | inputs | positive | The document's path |
| n/a | types | | Takes text only |
| n/a | nest | | The chain case uses it inside one expression |
| [chain-body-length](chain-body-length.kav) | chain | positive | Body, text, trimmed, checked |
| n/a | places | | Pure: no capability, so no place differs |
| [edges-cache-header](edges-cache-header.kav) | edges | positive | `no-cache` |
| [misuse-a-number-for-the-path](misuse-a-number-for-the-path.kav) | misuse | negative | A number for the path |
| n/a | fails | | It never fails |
| n/a | attack | | `spec_path` comes from the app's own `docs(path)`, never from a request; see the open question on quoting it |
