# rath.App.docs

`app.docs(path, access: Access.SignedIn, title: "API", version: "0.1.0") -> App<S>` serves Swagger UI at `path` and the OpenAPI 3.1 document, made from the app's typed routes, at `path/openapi.json`. Like every route, they need sign-in unless `access: Access.Public`. Documented in [guide 4](../../../../docs/guide/04-api-docs.md), [decision 0005](../../../../docs/decisions/0005-api-docs-from-types.md) and the [rath README](../../../../packages/rath/README.md). What the document holds is OpenAPI's (`rath/openapi.kav`); these cases check only what guide 4 says the docs show.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-public-docs](basic-public-docs.kav) | basic | positive | The document's title and version |
| n/a | forms | | a method with one form |
| [inputs-paths.cases.toml](inputs-paths.cases.toml) | inputs | positive, 4 rows | `/docs`, a trailing `/`, nested and other paths |
| n/a | chain | | `docs` gives the app; every case chains it |
| [mix-docs-by-setting](mix-docs-by-setting.kav) | mix | positive | Public or signed-in docs chosen from a setting |
| [edges-what-the-document-says](edges-what-the-document-says.kav) | edges | positive | `{id}` path parameters, summary and description from `///`, a required body, no token on public routes |
| [edges-raw-route-left-out](edges-raw-route-left-out.kav) | edges | positive | Raw routes are not in the document |
| [edges-page-content-policy](edges-page-content-policy.kav) | edges | positive | The page's own content policy |
| [misuse-access-as-text](misuse-access-as-text.kav) | misuse | negative | Text where an `Access` goes |
| [fails-path-taken](fails-path-taken.kav) | fails | failure | Docs on a path a route has: `BadRoute` |
| [attack-docs-need-sign-in.cases.toml](attack-docs-need-sign-in.cases.toml) | attack | failure, 3 rows | The page, its script and the document: 401 without a good token |
| n/a | places | | no capability; called where the app is built |
| n/a | stages | | no `require`; the same at every stage |
