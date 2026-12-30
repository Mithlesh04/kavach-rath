# problem.FieldError

`problem.FieldError { path: String, problem: String }`: one field of a request that was wrong: where (`items[2].qty`, or `""` for the whole body) and what was expected there. A 422's `errors` lists them. Documented in [src/lib.kav](../../../../packages/problem/src/lib.kav) and [guide 2](../../../../docs/guide/02-handlers-and-input.md#validation-is-the-records-invariants).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-from-invalid](basic-from-invalid.kav) | basic | positive | where and what, from invalid |
| [forms-literal](forms-literal.kav) | forms | positive | made by hand, short name or through the package |
| n/a | layout | | Made by the tool from the other cases |
| n/a | inputs | | A record: its fields are shown in forms |
| n/a | types | | Two `String` fields, no generics |
| n/a | nest | | Shown in [problem/forms-every-field](../problem/forms-every-field.kav) |
| n/a | chain | | Shown in [to-json/inputs-every-member](../to-json/inputs-every-member.kav) |
| n/a | places | | Pure: no capability |
| n/a | mix | | Shown with Kavach's decoding in [invalid](../invalid/README.md) |
| [edges-whole-body](edges-whole-body.kav) | edges | positive | the empty path, written to JSON |
| [misuse-missing-problem](misuse-missing-problem.kav) | misuse | negative | problem left out |
| [misuse-message-field](misuse-message-field.kav) | misuse | negative | a field it doesn't have |
| n/a | fails | | Making one can't fail: it has no invariant |
| n/a | recipes | | Shown in [invalid/attack-mass-assignment](../invalid/attack-mass-assignment.kav) |
| n/a | stages | | Nothing in it is checked while compiling |
