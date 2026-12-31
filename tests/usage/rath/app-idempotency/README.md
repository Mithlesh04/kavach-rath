# rath.App.idempotency

`app.idempotency(seconds: Int = 86_400) -> App<S>` makes a repeated `POST` or `PATCH` with the same `idempotency-key` header get the first answer, kept `seconds`, with `idempotent-replayed: true`, so a retried payment runs once. The key sent with another body is 422; while the first still runs, 409. It `require`s `seconds > 0 and seconds <= 604_800` (a week). Documented in the [rath README](../../../../packages/rath/README.md), [guide 7](../../../../docs/guide/07-services.md#rules-to-follow-now) and [design/architecture.md](../../../../docs/design/architecture.md#the-path-of-a-request).

It covers the keys themselves too, through an app with `idempotency()`: the types that hold them are Rath's own.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-retry-runs-once](basic-retry-runs-once.kav) | basic | positive | A retried POST runs once and gets the first answer |
| [edges-a-bad-key-is-400](edges-a-bad-key-is-400.kav) | edges | positive | a key with a space, or of 256 characters: 400 |
| n/a | forms | | a method with one form |
| n/a | inputs | | one number; its values are the `edges` and `misuse` rows; the methods it covers are in [attack-methods](attack-methods.cases.toml) |
| n/a | chain | | `idempotency` gives the app; every case chains it |
| [edges-keep-time.cases.toml](edges-keep-time.cases.toml) | edges | positive, 4 rows | A minute, a day, one under a week, a week |
| [edges-one-second-allowed](edges-one-second-allowed.kav) | edges | positive | One second, the shortest, is allowed |
| [edges-without-a-key](edges-without-a-key.kav) | edges | positive | No key: every POST runs |
| [edges-key-length.cases.toml](edges-key-length.cases.toml) | edges | positive, 3 rows | 1 and 255 characters, punctuation: claimed |
| [misuse-keep-time-out-of-range.cases.toml](misuse-keep-time-out-of-range.cases.toml) | misuse | negative, 4 rows | 0, -1, a week and a second, a year: always break the `require` (7.7) |
| [stages-worked-out-past-a-week](stages-worked-out-past-a-week.kav) | stages | failure | Eight days worked out while running: a panic |
| [attack-a-retried-post-runs-once](attack-a-retried-post-runs-once.kav) | attack | positive | A retry replays the first answer and charges once |
| [attack-a-key-reused-for-another-body](attack-a-key-reused-for-another-body.kav) | attack | positive | Another body under the key: 422 |
| [attack-methods.cases.toml](attack-methods.cases.toml) | attack | 4 rows | POST and PATCH claim a key; PUT and DELETE just run |
| [attack-a-key-scoped-to-its-user](attack-a-key-scoped-to-its-user.kav) | attack | positive | Another user's same key gets their own answer |
| [attack-a-key-scoped-to-its-path](attack-a-key-scoped-to-its-path.kav) | attack | positive | The same key on another route runs it |
| [attack-a-server-error-is-not-kept](attack-a-server-error-is-not-kept.kav) | attack | positive | A 503 isn't kept: the retry runs |
| n/a | fails | | a request still running (409) needs two requests at once, which `handle` can't make in order |
| n/a | edges | | the cap of 100,000 keys (503 when none has expired) needs as many keys; checked in `packages/rath/src/idempotency.test.kav` |
| n/a | places | | no capability; called where the app is built |
