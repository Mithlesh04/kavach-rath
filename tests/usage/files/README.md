# files

Usage cases for the `files` package: static files served from a folder, safely ([package README](../../../packages/files/README.md)). It only reads files; [project.toml](../project.toml) grants it `Fs.read`. Format: [format.md](../format.md).

Cases that serve files give them with `File:` headers (or a table's `files`), so the files sit in the case's own project folder, and say `Needs: files`. Attack cases put a real file where a trick would reach it (`secrets.txt` above the folder, `.env`, `.git/config` inside it), so a refusal shows that nothing was found, not that nothing was there. Cases through a Rath app call `app.handle` and need no network.

| Item | Kind | Cases | About |
|---|---|---|---|
| [files.safe_path](safe-path/README.md) | function | 54 and 1 matrix | plain names kept; every trick refused, never repaired |
| [files.etag](etag/README.md) | function | 11 | a weak tag from size and time |
| [files.matches](matches/README.md) | function | 14 | `if-none-match` compared weakly, lists, `*` |
| [files.page_policy](page-policy/README.md) | constant | 6 | the policy HTML pages get |
| [files.serve](serve/README.md) | function | 50 and 1 matrix | files, index pages, 304, path tricks, hidden files, links, SVG scripts |

## Open questions

Answered 2026-12-31 in the [package README](../../../packages/files/README.md) (its Details): the length limits, names past ASCII and look-alikes, the extension's case, an unsafe `index`, `HEAD`, and the 404 body; `etag` now `require`s a size of 0 or more. Cases: [safe-path/edges-length-limits](safe-path/edges-length-limits.cases.toml), [safe-path/edges-names-past-ascii](safe-path/edges-names-past-ascii.cases.toml).

