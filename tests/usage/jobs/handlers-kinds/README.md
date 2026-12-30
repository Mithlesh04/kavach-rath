# jobs.Handlers.kinds

`h.kinds() -> [String]`: the kinds that have a handler, scheduled ones too. A worker claims only these, so during a rolling deploy older instances leave new kinds to newer ones. Documented in [lib.kav](../../../../packages/jobs/src/lib.kav) and [decision 0013](../../../../docs/decisions/0013-background-jobs-on-a-queue-interface.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-the-kinds-added](basic-the-kinds-added.kav) | basic | positive | a typed kind and a scheduled one |
| n/a | forms | | one way to write it: a method with no arguments |
| n/a | inputs | | it takes no arguments |
| [nest-in-a-condition](nest-in-a-condition.kav) | nest | positive | `contains` on its result in an `if` |
| [chain-then-claim](chain-then-claim.kav) | chain | positive | given to `claim` as the kinds a worker runs |
| [edges-none](edges-none.kav) | edges | positive | handlers with no kind give an empty list |
| [misuse-a-kind-given](misuse-a-kind-given.kav) | misuse | negative | it takes no arguments |
| n/a | fails | | it can't fail |
