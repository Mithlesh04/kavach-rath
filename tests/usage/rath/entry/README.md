# rath.Entry

`Entry<S>` is one route of an app with state `S`: `method`, `pattern`, `public`, `roles`, `callers` (default `[]`), `run` (a function `fn(Request, {String: String}, Ctx<S>) -> Response`), `op` (its `Operation` for the API docs) and `documented` (default `true`). `get`, `post` and the others make one with `rath.typed.entry`; `raw` builds one by hand; `with_route` adds one to an app. Listed in the [rath README](../../../../packages/rath/README.md); how routes of many types fit one list is in [design/architecture.md](../../../../docs/design/architecture.md#typed-handlers).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-read-a-made-entry](basic-read-a-made-entry.kav) | basic | positive | An entry from `typed.entry`, its fields and defaults |
| [forms-by-hand](forms-by-hand.kav) | forms | positive | A record literal with `run` and an `Operation`, answered by an app |
| [forms-copied-with-changes](forms-copied-with-changes.kav) | forms | positive | Copies made with `with`: callers added, roles added |
| [edges-defaults-of-a-hand-made-entry](edges-defaults-of-a-hand-made-entry.kav) | edges | positive | `callers` and `documented` left out take their defaults |
| [misuse-without-run](misuse-without-run.kav) | misuse | negative | An entry without `run` |
| [misuse-change-a-const-entry](misuse-change-a-const-entry.kav) | misuse | negative | A field of a `const` entry assigned |
| n/a | fails | | an `Entry` is a value; what fails with it is in [app-with-route](../app-with-route/README.md) |
| n/a | places | | no capability |
