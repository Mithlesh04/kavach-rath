# jobs.Queue

`pub(out) interface Queue`: where jobs wait, with eight methods: `add`, `claim`, `finish`, `again`, `retry` and `bury` for the worker, `buried` and `revive` for people. Times are Unix milliseconds. `memory.new()` gives one in memory; an app with a database implements it on its own tables. Documented in [decision 0013](../../../../docs/decisions/0013-background-jobs-on-a-queue-interface.md), [guide 10](../../../../docs/guide/10-background-jobs.md#keep-jobs-in-your-database) and [readme jobs](../../../../packages/jobs/README.md). Each method has its own folder: [add](../queue-add/README.md), [claim](../queue-claim/README.md), [finish](../queue-finish/README.md), [again](../queue-again/README.md), [retry](../queue-retry/README.md), [bury](../queue-bury/README.md), [buried](../queue-buried/README.md), [revive](../queue-revive/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-function-takes-any-queue](basic-a-function-takes-any-queue.kav) | basic | positive | a function written for `Queue` works on a memory queue |
| [forms-implemented-by-a-wrapper](forms-implemented-by-a-wrapper.kav) | forms | positive | an app's own type implements `Queue` by passing each call on |
| n/a | layout | | made by the tool from other cases |
| [types-held-in-a-record](types-held-in-a-record.kav) | types | positive | a record field typed `Queue` |
| n/a | edges | | an interface has no values of its own; its methods' edges are in their folders |
| [misuse-a-method-left-out](misuse-a-method-left-out.kav) | misuse | negative | a type that claims to be a `Queue` must have all eight methods |
