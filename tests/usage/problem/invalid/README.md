# problem.invalid

`problem.invalid(error: JsonError) -> Problem`: a 422 (`code: "Invalid"`, detail "The request has fields that are not right.") listing every problem of a decoding error, each with its path and `expected …`. Documented in the [problem README](../../../../packages/problem/README.md), [guide 2](../../../../docs/guide/02-handlers-and-input.md#validation-is-the-records-invariants) and Kavach's JSON decoding (Kavach spec 2.12). Its `example` clauses are not copied here.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-one-bad-field](basic-one-bad-field.kav) | basic | positive | a decoding error becomes a 422 naming the field |
| n/a | forms | | One way to write it: a function call |
| n/a | layout | | Made by the tool from the other cases |
| [inputs-built-by-hand](inputs-built-by-hand.kav) | inputs | positive | a JsonError built by hand |
| n/a | types | | Takes `JsonError`, gives `Problem` |
| [nest-in-a-response](nest-in-a-response.kav) | nest | positive | inside response |
| [chain-to-json](chain-to-json.kav) | chain | positive | a field of the wrong type written as problem JSON |
| n/a | places | | Pure: no capability |
| n/a | mix | | Shown with Kavach's `json.decode` in every case here |
| [edges-every-problem-listed](edges-every-problem-listed.kav) | edges | positive | every problem, in the document's order |
| [edges-no-problems](edges-no-problems.kav) | edges | positive | no problems: still 422, no errors member |
| [edges-other-errors](edges-other-errors.cases.toml) | edges | positive, 4 rows | `Syntax`, `TooDeep`, `TooLarge`, `DuplicateKey`: one problem at path `""` |
| [misuse-not-a-json-error](misuse-not-a-json-error.kav) | misuse | negative | a sentence where a JsonError goes |
| n/a | fails | | It can't fail |
| [attack-mass-assignment](attack-mass-assignment.kav) | attack | positive | a smuggled is_admin is named and refused |
| n/a | recipes | | Shown in [response/recipes-answer-a-handler-error](../response/recipes-answer-a-handler-error.kav) |
| n/a | stages | | It has no contract to check while compiling |
