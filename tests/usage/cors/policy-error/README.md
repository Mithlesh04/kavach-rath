# cors.PolicyError

`cors.PolicyError = AnyOriginWithCredentials | BadOrigin(origin: String, reason: String) | BadMaxAge(seconds: Int)`: why a policy is refused: `*` with credentials (every site could act as the user), an origin that isn't `scheme://host[:port]`, or a negative `max_age`. Documented in [src/lib.kav](../../../../packages/cors/src/lib.kav) and the [cors README](../../../../packages/cors/README.md). The policies that cause each one are in [check](../check/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-match](basic-match.kav) | basic | positive | a match says why a policy was refused |
| [forms-each-variant](forms-each-variant.kav) | forms | positive | each variant by hand |
| n/a | layout | | Made by the tool from the other cases |
| n/a | inputs | | A union: its variants are shown in forms |
| n/a | types | | No generics |
| n/a | nest | | Shown in edges-reason-text: a match inside a catch |
| n/a | chain | | A union has no methods of its own |
| n/a | places | | Pure: no capability |
| n/a | mix | | Shown in [check](../check/README.md) |
| [edges-reason-text](edges-reason-text.kav) | edges | positive | the origin as written, and its reason |
| [edges-pattern-reason](edges-pattern-reason.cases.toml) | edges | positive, 5 rows | each reason text, bad patterns too |
| [misuse-not-covered](misuse-not-covered.kav) | misuse | negative | a match without BadMaxAge |
| n/a | fails | | Making one can't fail |
| n/a | recipes | | Shown in basic-match |
| n/a | stages | | Nothing in it is checked while compiling |
