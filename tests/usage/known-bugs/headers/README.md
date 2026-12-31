# Headers

Headers: `authorization` forms, header injection from a handler, a 204 with a body.

Reported against: Response splitting in Node.js and PHP; bodies sent on 204 by some frameworks. Each row says which report it comes from in its `name`.

| Case | Category | Check | About |
|---|---|---|---|
| [attack-authorization.cases.toml](attack-authorization.cases.toml) | attack | 7 rows | bearer forms taken and refused |
| [attack-header-injection.kav](attack-header-injection.kav) | attack | failure | a line break from a request can't add a header |
| [recipes-a-204-has-no-body.kav](recipes-a-204-has-no-body.kav) | recipes | positive | a 204 sends no body |
