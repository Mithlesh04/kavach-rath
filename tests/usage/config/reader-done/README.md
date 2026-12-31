# config.Reader.done

`c.done() ! ConfigError`: fails with every problem noted so far, in the order the settings were read, or does nothing when there is none. Call it once, after reading every setting, so a bad deploy says everything that is wrong in one message. Documented in [readme config](../../../../packages/config/README.md) and [guide 9](../../../../docs/guide/09-settings-and-data.md#settings).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-nothing-wrong](basic-nothing-wrong.kav) | basic | positive | with every setting right, it doesn't fail |
| n/a | forms | | one way to write it: a method with no arguments |
| n/a | inputs | | it takes no arguments; what it reports comes from the getters |
| [chain-try-in-a-loader](chain-try-in-a-loader.kav) | chain | positive | `try c.done()` passes the error to the loader's caller |
| [edges-nothing-read](edges-nothing-read.kav) | edges | positive | a reader nothing was read from has no problems |
| [edges-every-problem-in-order](edges-every-problem-in-order.kav) | edges | positive | five problems from five getters, in the order read |
| [misuse-not-handled](misuse-not-handled.kav) | misuse | negative | it can fail: a bare call is refused |
| [fails-the-error-value](fails-the-error-value.kav) | fails | failure | the `ConfigError` it fails with, as `main` sees it: `error: …` on standard error, exit 1 |
