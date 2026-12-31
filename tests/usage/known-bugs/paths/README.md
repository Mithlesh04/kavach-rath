# Paths

Path tricks: case, trailing slashes, `;` parameters, `..;/`, encoded and double-encoded dots and slashes, backslashes, NUL, overlong UTF-8; control characters.

Reported against: Tomcat and Spring (`..;/`, `;jsessionid`, case-blind and trailing-slash matching), Express static servers (`%2e%2e`), IIS and Windows Node.js (`%5c`), PHP (NUL truncation), Node.js and PHP (response splitting). Each row says which report it comes from in its `name`.

| Case | Category | Check | About |
|---|---|---|---|
| [attack-control-characters.cases.toml](attack-control-characters.cases.toml) | attack | 7 rows | CR, LF, tab, DEL, ESC and NUL in a piece are 400 |
| [attack-paths-to-a-protected-route.cases.toml](attack-paths-to-a-protected-route.cases.toml) | attack | 22 rows | path tricks never reach a sign-in-only route |
