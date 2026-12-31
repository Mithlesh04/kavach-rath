# Queries

Query strings: a field twice, PHP's `[]` and `[$ne]` syntax, `__proto__` in brackets, NUL, bad escapes.

Reported against: Parameter pollution between PHP, Java and proxies; `qs` objects in Express. Each row says which report it comes from in its `name`.

| Case | Category | Check | About |
|---|---|---|---|
| [attack-query-strings.cases.toml](attack-query-strings.cases.toml) | attack | 8 rows | a field twice is 400; brackets don't make objects |
