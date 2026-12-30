# rath.idempotency.fingerprint

`idempotency.fingerprint(r: Request) -> Bytes` is the fingerprint of a request's body: 32 bytes, the same for the same body and different for another. `app.idempotency()` keeps it with each key, so a key reused for a different body is refused (422). Documented in [idempotency.kav](../../../../packages/rath/src/idempotency.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-32-bytes](basic-32-bytes.kav) | basic | positive | 32 bytes |
| n/a | forms | | A function: one way to call it |
| n/a | layout | | Made by the tool from other cases |
| [inputs-same-and-other-bodies](inputs-same-and-other-bodies.kav) | inputs | positive | Same body, same fingerprint; another, another |
| [inputs-only-the-body-counts](inputs-only-the-body-counts.kav) | inputs | positive | Method, path and headers don't count |
| n/a | types | | Takes only `Request` |
| [nest-compare-two](nest-compare-two.kav) | nest | positive | Compared inside an `if` |
| [chain-to-hex-length](chain-to-hex-length.kav) | chain | positive | Listed and counted |
| n/a | places | | Pure: no capability, so no place differs |
| n/a | mix | | Its use with keys is in [app-idempotency](../app-idempotency/README.md) |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 5 rows | Empty, a space, key order, a trailing line break, Unicode |
| [misuse-body-instead-of-request](misuse-body-instead-of-request.kav) | misuse | negative | The body's bytes instead of the request |
| n/a | fails | | It never fails |
| n/a | attack | | The reused-key attacks are in [app-idempotency](../app-idempotency/README.md) |
