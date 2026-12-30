# client.internal_issuer

`client.internal_issuer = "internal"`: the issuer every internal token names; the signing key's id names the calling service. The callee checks with `app.auth_jwt(caller_keys, client.internal_issuer, "<its name>")`. Documented in [the client README](../../../../packages/client/README.md), [guide 7](../../../../docs/guide/07-services.md#who-may-call) and [decision 0006](../../../../docs/decisions/0006-services-talk-over-mutual-tls.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-the-issuer](basic-the-issuer.kav) | basic | positive | its value |
| n/a | forms | | one constant |
| n/a | layout | | made by the tool from other cases |
| n/a | inputs | | a constant takes nothing |
| n/a | types | | a `String` |
| [nest-in-the-callees-check](nest-in-the-callees-check.kav) | nest | positive | inside `jwt.Check` |
| n/a | chain | | covered by nest |
| n/a | places | | the same everywhere |
| [edges-not-a-provider-issuer](edges-not-a-provider-issuer.kav) | edges | failure | not a URL; refused for a provider's issuer |
| [misuse-assigned](misuse-assigned.kav) | misuse | negative | a new value assigned |
| n/a | fails | | never fails |
| n/a | recipes | | `rath.App.auth_jwt` with it is the recipe, under `rath/` |
| n/a | stages | | known while compiling everywhere |
