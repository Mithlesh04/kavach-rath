---
title: "files"
nav_order: 8
parent: API
---

{% raw %}
# files

Static files served from a folder, safely. Only reads files: grant it `can = ["Fs.read"]`. Uploads are the [uploads](uploads.html) package, so an app that only serves files never lets this one write or use the network.

```kavach
app.raw("GET", "/assets/*path", (r, p, _) => files.serve(r, "public", p["path"] ?? ""), access: Access.Public)
app.raw("GET", "/", (r, _, _) => files.serve(r, "public", ""), access: Access.Public)     // public/index.html
```

| Name | What |
|---|---|
| `serve(r, root, path, cache: "public, max-age=300", index: "index.html", policy: "")` | The file below `root` that `path` names, streamed: 404 when the path isn't safe or nothing is there, 304 when the client's `if-none-match` names it; a folder gives its `index` file |
| `safe_path(path) -> String?` | The path when it is safe, or `none` |
| `etag(size, modified_ms)`, `matches(header, tag)` | The entity tag, and whether `if-none-match` names it |
| `page_policy` | The content security policy HTML pages get: their own scripts, styles and images, nothing from other sites, no framing |

**What is never served:**

- Anything outside `root`: `..`, absolute paths, `C:`, `\`. A link anywhere along the path gives 404 (each folder on the way is looked at), so a link can't point outside. A link made between that check and the read isn't caught: let no one who may not read every file create links in `root`. A test makes a link to a file and one to a folder above, where the system allows links (on Windows, Developer Mode or administrator rights). A Windows junction counts as a link too: one made by hand with `mklink /J` gave 404.
- Hidden names: any piece starting with `.` (`.env`, `.git/config`).
- Names Windows treats specially: device names (`nul`, `com1`, `CONIN$`, also with a space before the extension, `con .txt`), a trailing dot or space, `:` (alternate data streams), `~` (short names: `GIT~1` is `.git`), and `<>"|?*`, which Windows refuses or reads as wildcards.
- Paths past the limits: over 1,024 characters, 32 pieces, or 255 characters a piece.

**Details.** Names past ASCII are plain names (`café.css`, `日本語.txt`); a look-alike of `.` or `/` (`．．`, `∕`) is a plain character to the disk, never a step up. An extension in any case counts: `page.HTML` gets `page_policy`. An `index` the app gives that isn't a safe path finds nothing (404). A `HEAD` request takes a `GET` route; Kavach's server sends its headers without the body. A 404 says only `not found`, never the path or why.

Kavach's `http.file` streams the file, with its type from the extension and its length, so a file of any size takes little memory. On Linux, over a plain connection (TLS ended at a proxy in front), the system sends it straight from the disk to the socket (`sendfile`), without passing it through the program. Every answer says `nosniff`; HTML pages get `page_policy`, other files a policy that runs nothing (an SVG's script stays dead), even without Rath around it. A `HEAD` request gets the same headers, without the file (Kavach's server sees to it). For file names that change with their contents (`app.3f9a1c.js`), pass `cache: "public, max-age=31536000, immutable"`.

**Not yet:** ranges (`Range: bytes=…`), compressed copies (`.br`, `.gz`), and `last-modified`.

| File | What |
|---|---|
| [src/lib.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/files/src/lib.kav) | The package; path rules as examples |
| [src/lib.test.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/files/src/lib.test.kav) | Files, an index page, 304, and the tricks that find nothing, links among them |

{% endraw %}
