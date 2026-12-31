# Bodies

JSON bodies: prototype pollution keys, type juggling, numbers past every type, NoSQL operators, duplicate keys, lenient syntax, deep nesting.

Reported against: Node.js body parsers (`__proto__`), PHP (type juggling, `strcmp` with a list), Java parsers (huge numbers), MongoDB apps (`$ne`). Each row says which report it comes from in its `name`.

| Case | Category | Check | About |
|---|---|---|---|
| [attack-json-bodies.cases.toml](attack-json-bodies.cases.toml) | attack | 24 rows | each body refused: 400 when it isn't JSON, 422 when it doesn't fit |
