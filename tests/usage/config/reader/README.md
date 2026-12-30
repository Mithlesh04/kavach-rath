# config.Reader

`pub(out) type Reader`: reads settings by name. Its fields are private: [`from_env()`](../from-env/README.md) and [`from_map(values)`](../from-map/README.md) make one. Getters never fail: a missing or bad value is noted and a stand-in returned, and [`done()`](../reader-done/README.md) fails with every note. Copies of a reader share their notes. Its getters: [text](../reader-text/README.md), [int](../reader-int/README.md), [bool](../reader-bool/README.md), [list](../reader-list/README.md), [choice](../reader-choice/README.md), [duration](../reader-duration/README.md), [secret_text](../reader-secret-text/README.md). Every getter's type, source and presence together are in [mix-getters.matrix.toml](../mix-getters.matrix.toml) and [mix-text-and-list.matrix.toml](../mix-text-and-list.matrix.toml). Documented in [readme config](../../../../packages/config/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-read-then-done](basic-read-then-done.kav) | basic | positive | a reader reads settings, and `done` checks them |
| [forms-from-a-map-or-the-environment](forms-from-a-map-or-the-environment.kav) | forms | positive | the two ways to make one read the same settings |
| n/a | layout | | made by the tool from other cases |
| [types-a-parameter](types-a-parameter.kav) | types | positive | a loader takes a `Reader`, so tests give it fixed values |
| [edges-copies-share-their-notes](edges-copies-share-their-notes.kav) | edges | positive | a problem noted through a copy is reported by `done` on the first |
| [misuse-made-by-name](misuse-made-by-name.kav) | misuse | negative | its fields are private |
