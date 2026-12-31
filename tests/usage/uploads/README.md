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
| [uploads.status](status/README.md) | function | 13 | 400, 413, 415, 500 |
| [uploads.sniff](sniff/README.md) | function | 30 | a kind from the first bytes; scripts are no kind |
| [uploads.extension](extension/README.md) | function | 7 | a saved file's ending |
| [uploads.shown](shown/README.md) | function | 24 | a user's file name made safe to show |
| [uploads.save](save/README.md) | function | 43 and 1 matrix | forms saved; every limit at, under and past; type lies, climbing names, cut-off forms |
| [uploads.sweep](sweep/README.md) | function | 13 | old `.part-` files removed |

`uploads.joined` is `pub`, not `pub(out)`: other packages can't call it.

## Open questions

Answered 2026-12-31 in the [package README](../../../packages/uploads/README.md) (its Details), each with a case in [save](save/README.md): a missing folder, the endings, another boundary, empty parts, fields that aren't text, two fields of one name (now refused, `Twice`), and `shown`'s 200 characters.

