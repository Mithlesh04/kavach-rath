# known-bugs

Attacks taken from bugs reported against other web stacks: Node.js (Express, its body parsers and `qs`), PHP, and Java (Spring, Tomcat), with IIS and Windows servers where a file name or a path is concerned. Each case sends Rath the input that broke them and checks that Rath refuses it, or that it does no harm (asked 2026-12-31). Format: [format.md](../format.md).

Most cases are tables of combinations: one row per variant of a trick, with the report it comes from in the row's `name`. A case's `Item:` is the Rath item that must hold: `rath.App.handle` for paths and methods, `rath.App.post` for bodies, `files.safe_path` for file names. Every table builds the same small app: a route only a signed-in admin may call, a public raw route under `/public/*path`, and a typed `POST /items`. A path trick passes only if it never reaches the admin route without sign-in.

Writing them found and fixed, each with a test: a header value with a line break from a request, a 204 sent with a body, a look-alike or non-UTF-8 `content-type` taken as JSON, a query field given twice answered with the first, control characters in path pieces, Windows device names with a space and Windows wildcards in file names, idempotency answers kept without a size limit, and a memory job queue without a limit.

| Folder | Cases | What |
|---|---|---|
| [paths/](paths/README.md) | 29 | Path tricks: case, trailing slashes, `;` parameters, `..;/`, encoded and double-encoded dots and slashes, backslashes, NUL, overlong UTF-8; control characters |
| [bodies/](bodies/README.md) | 24 | JSON bodies: prototype pollution keys, type juggling, numbers past every type, NoSQL operators, duplicate keys, lenient syntax, deep nesting |
| [content-types/](content-types/README.md) | 11 | `content-type` tricks: simple-request types that skip a preflight, look-alikes, lists, other charsets |
| [queries/](queries/README.md) | 8 | Query strings: a field twice, PHP's `[]` and `[$ne]` syntax, `__proto__` in brackets, NUL, bad escapes |
| [methods/](methods/README.md) | 10 | Methods and overrides: TRACE, CONNECT, WebDAV, lower case; `x-http-method-override`, `x-original-url` |
| [headers/](headers/README.md) | 9 | Headers: `authorization` forms, header injection from a handler, a 204 with a body |
| [files/](files/README.md) | 28 | File names: `..;`, trailing dots and spaces, NTFS streams, 8.3 short names, devices, Unicode slashes, Windows wildcards |
| [resources/](resources/README.md) | 2 | Memory: an answer too large to keep for idempotency, a full job queue |
| **All** | **121** | |

Not here, and why: request smuggling (`Content-Length` with `Transfer-Encoding`) is decided by Kavach's HTTP server before Rath sees a request, so it is tested there; JWT `alg: none` and algorithm confusion are in [auth/jwt-verify](../auth/jwt-verify/README.md); CORS `null` and look-alike origins in [rath/app-cors](../rath/app-cors/README.md); `x-forwarded-for` spoofing in [ratelimit/client-address](../ratelimit/client-address/README.md).
