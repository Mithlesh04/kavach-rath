# files

Usage cases for the `files` package: static files served from a folder, safely ([package README](../../../packages/files/README.md)). It only reads files; [project.toml](../project.toml) grants it `Fs.read`. Format: [format.md](../format.md).

Cases that serve files give them with `File:` headers (or a table's `files`), so the files sit in the case's own project folder, and say `Needs: files`. Attack cases put a real file where a trick would reach it (`secrets.txt` above the folder, `.env`, `.git/config` inside it), so a refusal shows that nothing was found, not that nothing was there. Cases through a Rath app call `app.handle` and need no network.

| Item | Kind | Cases | About |
|---|---|---|---|
| [files.safe_path](safe-path/README.md) | function | 42 and 1 matrix | plain names kept; every trick refused, never repaired |
| [files.etag](etag/README.md) | function | 11 | a weak tag from size and time |
| [files.matches](matches/README.md) | function | 14 | `if-none-match` compared weakly, lists, `*` |
| [files.page_policy](page-policy/README.md) | constant | 6 | the policy HTML pages get |
| [files.serve](serve/README.md) | function | 50 and 1 matrix | files, index pages, 304, path tricks, hidden files, links, SVG scripts |

## Open questions

- **Length limits.** `safe_path` refuses a path over 1,024 characters, more than 32 pieces, or a piece over 255 characters. These numbers are in the code but not in the README or the doc comment. Are they part of the contract? Once documented, cases at, under and past each limit follow.
- **Unicode names.** Are names past ASCII safe (`café.css`, `こんにちは.txt`)? And are Unicode look-alikes of `.` or `/` (`．．`, `∕`) refused? The docs list what is refused, and nothing on these.
- **Case of the extension.** Does `page.HTML` get the page policy? The code lowercases the name; the README says "HTML pages".
- **An unsafe `index`.** What should `serve(..., index: "../secret.html")` do? The code gives 404; the docs only say a folder gives its index file "when one is named". It is the app's own argument, not a client's.
- **Negative facts.** `etag` has no `require`; is `etag(-1, -1)` meant to be possible?
- **`HEAD`.** The README says a `HEAD` request gets the same headers without the file, from Kavach's server. Through `app.handle` there is no server; does Rath route `HEAD` to a `GET` raw route? The guide doesn't say, so the method matrix leaves `HEAD` out.
- **The 404 body.** Does the "answer leaks nothing" rule fix what a 404's body says? Cases print the status and `nosniff`, not the body.
