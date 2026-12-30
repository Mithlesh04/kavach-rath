# contract.route

`contract.route<P, R, E>(method: String, pattern: String) -> Route<P, R, E>`, with `require ["GET", "POST", "PUT", "PATCH", "DELETE"].contains(method)` and `require pattern.starts_with("/")`: a route value, for a contract package: `pub fn create_order() -> Route<NewOrder, Order, OrderError> { contract.route("POST", "/orders") }`. Documented in the [contract README](../../../../packages/contract/README.md) and [src/lib.kav](../../../../packages/contract/src/lib.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-post](basic-post.kav) | basic | positive | a route value whose types come from the result type |
| n/a | forms | | One way to call it; the ways to write a Route are in [route-type](../route-type/README.md) |
| n/a | layout | | Made by the tool from the other cases |
| [inputs-pattern-from-a-const](inputs-pattern-from-a-const.kav) | inputs | positive | a pattern built from a constant |
| [inputs-type-arguments](inputs-type-arguments.kav) | inputs | positive | the types given to the call |
| n/a | types | | Shown in inputs-type-arguments |
| [nest-in-parts](nest-in-parts.kav) | nest | positive | method and pattern into contract.parts |
| n/a | chain | | Gives a record without methods; nest covers it |
| n/a | places | | Pure: no capability |
| n/a | mix | | Shown with parts in nest-in-parts |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 5 rows | every method it takes; root, named and rest patterns |
| [misuse-refused.cases.toml](misuse-refused.cases.toml) | misuse | failure, 6 rows | other methods and patterns without `/`: its require panics |
| n/a | fails | | Every failure is a mistake in the contract: listed as misuse |
| n/a | attack | | Its input is the contract's own code |
| n/a | recipes | | Shown in [parts/recipes-build-a-client-request](../parts/recipes-build-a-client-request.kav) |
| n/a | stages | | Its requires don't compare with a number, so Kavach 7.7 finds nothing while compiling: every broken one is a panic, shown in misuse |
