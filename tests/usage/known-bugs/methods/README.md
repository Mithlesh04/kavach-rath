# Methods

Methods and overrides: TRACE, CONNECT, WebDAV, lower case; `x-http-method-override`, `x-original-url`.

Reported against: Express's method-override, IIS and Symfony's rewrite headers, cross-site tracing. Each row says which report it comes from in its `name`.

| Case | Category | Check | About |
|---|---|---|---|
| [attack-methods.cases.toml](attack-methods.cases.toml) | attack | 6 rows | methods other than the route's are 405 |
| [attack-overrides.cases.toml](attack-overrides.cases.toml) | attack | 4 rows | override and rewrite headers change nothing |
