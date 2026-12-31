# contract.Route

`contract.Route<P, R, E> { method: String, pattern: String }`: a route of a service as a value: `P` its input, `R` its result, `E` its error. The service answers it and callers call it, so a change to one of its types is a compile error in every caller. Documented in the [contract README](../../../../packages/contract/README.md), [src/lib.kav](../../../../packages/contract/src/lib.kav) and [guide 7](../../../../docs/guide/07-services.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-fields](basic-fields.kav) | basic | positive | method and pattern of a typed route |
| [forms-literal](forms-literal.kav) | forms | positive | a literal with its types, equal to one contract.route makes |
| [forms-contract-module](forms-contract-module.kav) | forms | positive | routes in a contract module of their own |
| n/a | layout | | Made by the tool from the other cases |
| n/a | inputs | | A record: its fields are shown in forms |
| n/a | types | | Shown in every case: three type parameters |
| n/a | nest | | Shown in [route/nest-in-parts](../route/nest-in-parts.kav) |
| n/a | chain | | A record without methods of its own |
| n/a | places | | Pure: no capability |
| n/a | mix | | Shown with parts in [parts/recipes-build-a-client-request](../parts/recipes-build-a-client-request.kav) |
| [edges-same-path-two-routes](edges-same-path-two-routes.kav) | edges | positive | one pattern, two methods, own types |
| [misuse-wrong-input-type](misuse-wrong-input-type.kav) | misuse | negative | a caller expecting another input type |
| [misuse-literal-checked-too](misuse-literal-checked-too.cases.toml) | misuse | negative, 3 rows | a route written out with a bad method or pattern: a compile error |
| n/a | fails | | Making one can't fail |
| n/a | recipes | | Shown in [parts/recipes-build-a-client-request](../parts/recipes-build-a-client-request.kav) |
| n/a | stages | | Nothing in it is checked while compiling beyond its types |
