# rath.App.compress

`app.compress(min_bytes: Int = 1_024) -> App<S>` sends text answers (JSON, HTML, CSS, JavaScript, SVG) of at least `min_bytes` in brotli, zstd or gzip, whichever the client wants most. Small answers, streamed answers and answers whose handler set `cache-control: no-transform` go out as they are; every answer that could be compressed says `vary: accept-encoding`. It `require`s `min_bytes` from 1 to 1_048_576. Documented in [guide 2](../../../../docs/guide/02-handlers-and-input.md#compressed-answers), the [rath README](../../../../packages/rath/README.md) and the doc comments and examples of `packages/rath/src/compression.kav` (which has no `pub(out)` items of its own, so its behaviour is covered here).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-brotli-for-a-long-list](basic-brotli-for-a-long-list.kav) | basic | positive | Brotli, smaller, and it decodes to the plain answer |
| n/a | forms | | a method with one form |
| [inputs-accept-encoding.cases.toml](inputs-accept-encoding.cases.toml) | inputs | positive, 5 rows | The format the client wants most, by weight; `identity` |
| n/a | chain | | `compress` gives the app; every case chains it |
| [edges-size.cases.toml](edges-size.cases.toml) | edges | positive, 7 rows | One under, at and one past `min_bytes`, for 100, the default and the largest |
| [edges-kept-as-they-are](edges-kept-as-they-are.kav) | edges | positive | BREACH: an answer with a secret, marked `no-store, no-transform`, goes out uncompressed; so does any answer of an app without `compress` |
| [edges-vary-without-accept](edges-vary-without-accept.kav) | edges | positive | No `accept-encoding`: plain, with `vary: accept-encoding` |
| [edges-strong-etag-made-weak](edges-strong-etag-made-weak.kav) | edges | positive | A strong `etag` becomes weak when compressed; plain keeps it; a weak one stays |
| [misuse-min-out-of-range.cases.toml](misuse-min-out-of-range.cases.toml) | misuse | negative, 3 rows | 0, -1 and one past the largest always break the `require` (7.7) |
| [misuse-min-as-text](misuse-min-as-text.kav) | misuse | negative | Text where the number goes |
| n/a | fails | | `compress` can't fail while running: a value out of range worked out while running panics as any `require` does |
| n/a | attack | | it enforces no security rule; its BREACH advice (`no-transform`) is in `edges-kept-as-they-are` |
| n/a | places | | no capability; called where the app is built |
| n/a | stages | | `misuse-min-out-of-range` is the compile-time side; see app-hsts and app-idempotency for the running side of the same rule |
