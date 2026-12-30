# rath.openapi.Operation

`openapi.Operation { method, pattern, public, status, input: Json, output: Json, error: Json, summary: String = "", description: String = "" }` is one route as the OpenAPI document needs it: its input, output and error schemas come from `json.schema` of the handler's types, and its summary and description from the handler's `///` comment. Every typed route has one (`Entry.op`); `openapi.response` turns a list of them into the document. Documented in [openapi.kav](../../../../packages/rath/src/openapi.kav), [guide 4](../../../../docs/guide/04-api-docs.md) and [decision 0005](../../../../docs/decisions/0005-api-docs-from-types.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-one-route](basic-one-route.kav) | basic | positive | Made and read |
| [forms-defaults-and-comments](forms-defaults-and-comments.kav) | forms | positive | Summary and description: defaults, and given with `with` |
| [forms-schemas-from-types](forms-schemas-from-types.kav) | forms | positive | Schemas from `json.schema` |
| n/a | layout | | Made by the tool from other cases |
| [edges-root-pattern](edges-root-pattern.kav) | edges | positive | `/` with empty schemas |
| [misuse-status-left-out](misuse-status-left-out.kav) | misuse | negative | No status |
| [misuse-schema-as-text](misuse-schema-as-text.kav) | misuse | negative | JSON text for a schema |
| n/a | attack | | It enforces no security rule |
