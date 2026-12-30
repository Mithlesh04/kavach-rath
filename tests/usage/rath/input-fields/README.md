# rath.input.fields

`input.fields(schema: Json) -> {String: Json}` (module `rath.input`) gives the fields of an input schema, by name: the `properties` of `json.schema<T>()`, or none when there are none. `ready` uses it to check that every piece of a route's path is a field of the handler's input ([design/architecture.md](../../../../docs/design/architecture.md#start-up-checks)). Its contract's `example` clauses are in `packages/rath/src/input.kav`; the shape of a schema, with fields in the order they are declared, is Kavach's spec 2.12.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-fields-of-a-record](basic-fields-of-a-record.kav) | basic | positive | A record's field names, in order |
| n/a | forms | | a function with one form |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 4 rows | The schema from a call, a const, a function, parsed back from text |
| [chain-a-field-to-its-kind](chain-a-field-to-its-kind.kav) | chain | positive | Each field into `input.kind` |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 4 rows | A number, an object without `properties`, empty `properties`, one property |
| [edges-no-input](edges-no-input.kav) | edges | positive | `NoInput` has no fields |
| [misuse-a-record-not-its-schema](misuse-a-record-not-its-schema.kav) | misuse | negative | A record value where its schema goes |
| n/a | fails | | `fields` can't fail: anything that isn't a schema with properties gives no fields |
| n/a | places | | no capability |
| n/a | stages | | no `require` |
