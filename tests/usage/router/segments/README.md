# router.path.segments

`segments(path: String) -> [String] ! PathError`, in the module `path` of the `router` package: the segments of a request's path, without its query or fragment, each percent-decoded; `/` has none. `.` and `..` (also escaped), `%2F`, `\` and `%5C`, empty segments, bad escapes and a byte 0 are refused, never normalised. `Router.find` calls it first. Documented in the [router README](../../../../packages/router/README.md#refused-when-matching), [src/path.kav](../../../../packages/router/src/path.kav) and [design/security-model.md](../../../../docs/design/security-model.md#input). Its `example` clauses are not copied here.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-split-a-path](basic-split-a-path.kav) | basic | positive | a path cut into pieces |
| n/a | forms | | One way to write it: a function call |
| n/a | layout | | Made by the tool from the other cases |
| [inputs-decoded-pieces](inputs-decoded-pieces.kav) | inputs | positive | a path in a variable, decoded piece by piece |
| n/a | types | | Takes `String`, gives `[String]`, no generics |
| [nest-count](nest-count.kav) | nest | positive | pieces counted in a print |
| [chain-breadcrumbs](chain-breadcrumbs.kav) | chain | positive | pieces joined into breadcrumbs |
| n/a | places | | Pure: no capability |
| n/a | mix | | Shown through `find` in [router-find](../router-find/README.md) |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 9 rows | query and fragment cut first, `+` kept, hidden names |
| [misuse-list-of-paths](misuse-list-of-paths.kav) | misuse | negative | a list passed where one path goes |
| [misuse-missing-try](misuse-missing-try.kav) | misuse | negative | a result that can fail used without try |
| n/a | fails | | Every failure is a refused path: listed as attack |
| [attack-values.cases.toml](attack-values.cases.toml) | attack | failure, 6 rows | the shared path attacks of [values.toml](../../values.toml), refused |
| [attack.cases.toml](attack.cases.toml) | attack | failure, 16 rows | each trick with the error it gets |
| [recipes-file-name-of-a-download](recipes-file-name-of-a-download.kav) | recipes | positive | a download's file name, refusing a climb |
| n/a | stages | | No compile-time check: a literal path runs as one from a request |
