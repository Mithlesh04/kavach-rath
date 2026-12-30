# client.CallError

`client.CallError<E> = Failed(error: E) | Refused(status: Int, code: String) | Network(reason: String) | BadAnswer(reason: String) | BadInput(error: ContractError) | Open | TimedOut`: why a call failed: the service answered with one of the route's errors (`Failed`), or with a problem that isn't one of them (`Refused`); the network failed; the answer couldn't be read; the input can't be sent; the breaker is open; the deadline passed. Documented in [the client README](../../../../packages/client/README.md) and [guide 7](../../../../docs/guide/07-services.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-match-the-other-services-error](basic-match-the-other-services-error.kav) | basic | positive | a nested pattern on the route's error |
| [forms-every-variant](forms-every-variant.kav) | forms | positive | all seven, printed |
| n/a | layout | | made by the tool from other cases |
| [edges-retry-or-give-up](edges-retry-or-give-up.kav) | edges | positive | a `_` arm |
| [misuse-match-misses-variants](misuse-match-misses-variants.kav) | misuse | negative | a `match` without the rest |

Where each variant comes from: `answer` (`Failed`, `Refused`, `BadAnswer`), `call` (`Network`, `BadInput`, `Open`, `TimedOut`).
