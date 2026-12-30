# uploads

Usage cases for the `uploads` package: forms with files (`multipart/form-data`) saved safely, under random names, with every size and count capped and every file's kind told by its first bytes ([package README](../../../packages/uploads/README.md)). It needs `Fs` and `Net`; [project.toml](../project.toml) grants both. Format: [format.md](../format.md).

Cases that save give themselves an empty folder with `File: uploads/` (or a table's `files`), build their forms with the [uploads_form](../fixtures/uploads_form.kav) fixture, and say `Needs: files`. A form is a `Request` value, so no case needs the network. Refusals print the error, its status, and how many files are left in the folder: always 0, since a refused form leaves nothing behind.

| Item | Kind | Cases | About |
|---|---|---|---|
| [uploads.Kind](kind/README.md) | union | 9 | PNG, JPEG, GIF, WebP, PDF |
| [uploads.Rules](rules/README.md) | type | 26 | sizes, counts and kinds a form may hold; invariants on each |
| [uploads.Saved](saved/README.md) | type | 8 | a saved file's field, shown name, kind, path, size |
| [uploads.Upload](upload/README.md) | type | 6 | a form's fields and saved files |
| [uploads.UploadError](upload-error/README.md) | union | 10 | why a form was refused |
| [uploads.status](status/README.md) | function | 12 | 400, 413, 415, 500 |
| [uploads.sniff](sniff/README.md) | function | 30 | a kind from the first bytes; scripts are no kind |
| [uploads.extension](extension/README.md) | function | 7 | a saved file's ending |
| [uploads.shown](shown/README.md) | function | 24 | a user's file name made safe to show |
| [uploads.save](save/README.md) | function | 42 and 1 matrix | forms saved; every limit at, under and past; type lies, climbing names, cut-off forms |
| [uploads.sweep](sweep/README.md) | function | 13 | old `.part-` files removed |

`uploads.joined` is `pub`, not `pub(out)`: other packages can't call it.

## Open questions

- **A missing folder.** `save` wants a folder that exists. With none, is the answer `CantSave` (500), or does Kavach's `fs.create_writer` make the folder? Kavach's spec doesn't say whether it makes missing parents, so no case states it.
- **Endings.** `extension` gives `jpg` for `Jpeg` (its example) and `png` for `Png` (the package's test). Are the others `gif`, `webp` and `pdf`?
- **A boundary that doesn't match.** A form whose body uses another boundary than its `content-type` names: is it refused (`NotAForm` or `CutOff`), or read as a form with no parts, giving an empty `Upload`?
- **Empty parts.** What does `save` do with a file of 0 bytes, or a file part with `filename=""` (what a browser sends when no file was chosen)? Both have no first bytes to tell a kind from.
- **Fields that aren't text.** A plain field whose bytes aren't UTF-8 is refused as `NotAllowed(field:)` in the code. Is that the rule? The docs say nothing about it.
- **Two fields of one name.** Which value does `Upload.fields` keep? The docs only say each part counts toward `max_fields`.
- **Characters or bytes.** `shown` keeps "200 characters at most". Is a name of 200 Japanese letters kept whole, or cut at 200 bytes? Cases use ASCII only.
