# rath.input.kind

`input.kind(field: Json) -> String` (module `rath.input`) gives the JSON type a field's schema asks for: `integer`, `number`, `boolean`, `array`, `string`, …; for an optional field, its other type; `string` when the schema names none. Rath uses it to turn text from the path and the query into numbers and `true`/`false` ([guide 2](../../../../docs/guide/02-handlers-and-input.md#where-input-comes-from)). Its `example` clauses are in `packages/rath/src/input.kav`; the schema of each Kavach type is spec 2.12.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-an-integer-field](basic-an-integer-field.kav) | basic | positive | `{"type": "integer"}` is `integer` |
| n/a | forms | | a function with one form |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 4 rows | The field as a literal, a const, parsed text, picked from a schema |
| [types.cases.toml](types.cases.toml) | types | positive, 13 rows | Each Kavach field type's kind: integers, numbers, Bool, text, lists, optionals, a dict |
| [nest-in-a-condition](nest-in-a-condition.kav) | nest | positive | Inside an `if`, to find the number fields |
| n/a | chain | | `kind` gives text; it is fed by `fields`, see [fields](../input-fields/chain-a-field-to-its-kind.kav) |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 5 rows | An optional with `null` last or first, no type, text, an array |
| [misuse-schema-and-name](misuse-schema-and-name.kav) | misuse | negative | A whole schema and a field name |
| n/a | fails | | `kind` can't fail |
| n/a | places | | no capability |
| n/a | stages | | no `require` |
