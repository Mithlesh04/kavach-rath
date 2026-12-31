# client.answer

`client.answer<R, E>(status: Int, body: Bytes) -> R ! CallError<E>`: the result an answer holds: an `R` for 2xx; for a problem answer, the route's error `E` rebuilt from its `code` and `data` (`Failed`), or `Refused(status, code)` when it isn't one of the route's errors; `BadAnswer` when the body can't be read as an `R`. Fields the types don't have are skipped, so a service can add fields without breaking its callers. Pure. Documented in [the client README](../../../../packages/client/README.md) and [packages/client/src/lib.kav](../../../../packages/client/src/lib.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-an-order-back](basic-an-order-back.kav) | basic | positive | a 201 answer |
| n/a | forms | | one function form, with its type arguments |
| n/a | layout | | made by the tool from other cases |
| [inputs-statuses-and-bodies.cases.toml](inputs-statuses-and-bodies.cases.toml) | inputs | positive, failure; 9 rows | 200, 201, an extra field, the route's errors, other problems, the route's code with data that doesn't fit, a missing field |
| n/a | types | | generic over the route's `R` and `E`, covered by every case |
| n/a | nest | | covered by chain |
| [chain-a-field-of-the-result](chain-a-field-of-the-result.kav) | chain | positive | `.item` of the result |
| n/a | places | | pure, no capability |
| [edges-not-text](edges-not-text.kav) | edges | failure | bytes that aren't UTF-8 |
| [edges-not-json](edges-not-json.kav) | edges | positive | an HTML error page: `Refused` with an empty code |
| [misuse-without-try](misuse-without-try.kav) | misuse | negative | the error left unhandled |
| n/a | fails | | every failure is an inputs, edges or attack row |
| [attack-a-hostile-answer.cases.toml](attack-a-hostile-answer.cases.toml) | attack | positive, 3 rows | a wrong type, a list, an error code the route doesn't have |
| n/a | recipes | | `build/recipes-a-call-without-a-network` |
| n/a | stages | | no `require` |
