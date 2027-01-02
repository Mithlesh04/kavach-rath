---
title: "uploads"
nav_order: 16
parent: API
---

{% raw %}
# uploads

Uploads from an HTML form (`multipart/form-data`), saved safely. Needs `Fs` and `Net`: grant them with `can = ["Fs", "Net"]`. Serving the files again is the [files](files.html) package.

```kavach
fn photo(r: Request, dir: String) -> Response uses Net, Fs {
    const got = uploads.save(r, dir, uploads.Rules(max_bytes: 2_000_000, max_files: 1)) catch e => return http.text(uploads.status(e), `{e}`)
    http.json_response(201, json.of({"saved": got.files.len()}))
}

app.raw("POST", "/photos", (r, _, _) => photo(r, "uploads"))     // signed in: not public
```

| Name | What |
|---|---|
| `save(r, dir, rules: Rules()) -> Upload ! UploadError` | Reads a `multipart/form-data` form and saves each file to `dir` under a random name; `Upload` has the plain `fields` and the `files` saved (`Saved`: field, `shown_name`, `kind`, `path`, `size`) |
| `Rules(max_bytes: 10 MB, max_files: 10, max_fields: 50, max_field_bytes: 64 KB, kinds: [Png, Jpeg, Gif, Webp])` | What a form may hold |
| `sniff(head) -> Kind?` | A file's kind from its first bytes: PNG, JPEG, GIF, WebP, PDF |
| `status(e)` | 400 (not a form, cut off, a field given twice), 413 (too large, too many), 415 (a kind not allowed, or a field that isn't UTF-8 text), 500 (couldn't save) |
| `sweep(dir, before_ms) -> Int` | Removes `.part-` files older than `before_ms` that a crash mid-upload left |
| `shown(name)` | A user's file name made safe to show: no folders, no control characters, 200 characters at most |

**What it rules out:** a file saved under the name the user gave (`../../app.kav`); a file trusted because of its `content-type` or extension (an SVG or HTML page carrying a script, sent as `cat.png`, is refused by its first bytes); and endless uploads (reading stops at the limit). A form that breaks a rule leaves nothing behind: each file is written as it arrives under a hidden `.part-` name, with its writer kept open until the whole form is read. A refused form, or a client that leaves midway, lets the writers go unfinished, and Kavach deletes their files. Only then are the files forced to the disk and renamed. Every part counts: a thousand fields of one name are refused, and plain fields count toward `max_bytes`. Only a crash mid-upload leaves `.part-` files; `uploads.sweep(dir, before_ms)` removes old ones (call it at start).

**Details.** A field holds one value: a second field of the same name is `Twice(field)`, as a check in front may have read the other one. A file input left empty (no file name, no bytes, what a browser sends when no file is chosen) is skipped; an empty file with a name has no first bytes to tell its kind, so it is `NotAllowed`. A plain field whose bytes aren't UTF-8 is `NotAllowed(field:)`. A body whose boundary isn't the one its `content-type` names is `CutOff`. `save` needs `dir` to exist (`CantSave` otherwise, 500). `extension` gives `png`, `jpg`, `gif`, `webp` and `pdf`. `shown` keeps 200 characters, whatever their script.

**Disk space.** `Rules` bound one form; many forms can still fill the disk. Keep uploads on a volume or a quota of their own, so a full upload folder can't stop the database or the logs, and limit uploads per user with `app.rate_limit`. A check of free space before saving waits for Kavach (K55).

A file is never held in memory whole: it goes to the disk 64 KB at a time (Kavach's `fs.create_writer`). A form keeps one file open per file it holds, so `max_files` is at most 100.

| File | What |
|---|---|
| [src/lib.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/uploads/src/lib.kav) | The package; file kinds as examples |
| [src/lib.test.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/uploads/src/lib.test.kav) | A photo saved, and tricks refused with nothing left behind |

{% endraw %}
