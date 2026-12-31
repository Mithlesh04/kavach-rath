# files.safe_path

`safe_path(path: String) -> String?`: the path when it is safe, or `none`. Safe means every piece is a plain name: none starting with `.`, none with `\`, `:` or a control character, none ending in `.` or a space, none a name Windows keeps for devices (`nul`, `com1`, `CONIN$`), and no `~` (Windows' short names: `GIT~1` is `.git`). The empty path is the folder itself. It refuses, never repairs ([package README](../../../../packages/files/README.md), [src/lib.kav](../../../../packages/files/src/lib.kav), [AGENTS.md section 4](../../../../AGENTS.md#4-security-rules)).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-plain-path](basic-a-plain-path.kav) | basic | positive | `css/site.css` |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 4 rows | a literal, a variable, a route's piece, an expression |
| [nest-in-a-check](nest-in-a-check.kav) | nest | positive | inside an `if` |
| [chain-pieces-of-a-safe-path](chain-pieces-of-a-safe-path.kav) | chain | positive | split into pieces |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 7 rows | deep, spaces, dots, names only like devices |
| [edges-empty](edges-empty.kav) | edges | positive | the empty path |
| [misuse-optional-as-text](misuse-optional-as-text.kav) | misuse | negative | a `String?` is not a `String` |
| n/a | fails | | pure; `none` is its refusal |
| [attack.cases.toml](attack.cases.toml) | attack | positive, 21 rows | climbing, hidden, absolute, drives, streams, devices, short names |
| [attack-control-characters.cases.toml](attack-control-characters.cases.toml) | attack | positive, 5 rows | NUL, line breaks, tab, DEL |
| [attack.matrix.toml](attack.matrix.toml) | attack | positive, matrix (pairwise) | each trick as the whole path, the first, a middle or the last piece |
| [edges-length-limits.cases.toml](edges-length-limits.cases.toml) | edges | positive, 7 rows | at and past 32 pieces, 255 a piece, 1,024 in all |
| [edges-names-past-ascii.cases.toml](edges-names-past-ascii.cases.toml) | edges | positive, 5 rows | accents, Japanese, look-alike dots, an upper-case extension |
