# Content types

`content-type` tricks: simple-request types that skip a preflight, look-alikes, lists, other charsets.

Reported against: CSRF against JSON APIs that accept `text/plain`, look-alike type checks in Express middleware. Each row says which report it comes from in its `name`.

| Case | Category | Check | About |
|---|---|---|---|
| [attack-content-types.cases.toml](attack-content-types.cases.toml) | attack | 11 rows | only `application/json` and `+json` types in UTF-8 |
