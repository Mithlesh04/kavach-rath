# Files

File names: `..;`, trailing dots and spaces, NTFS streams, 8.3 short names, devices, Unicode slashes, Windows wildcards.

Reported against: IIS (`::$DATA`, short names), Tomcat (`..;`), Windows servers in Node.js and PHP. Each row says which report it comes from in its `name`.

| Case | Category | Check | About |
|---|---|---|---|
| [attack-file-names.cases.toml](attack-file-names.cases.toml) | attack | 28 rows | every such name refused |
