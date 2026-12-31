# router.path.PathError

`PathError = NotAbsolute | EmptySegment | DotSegment | EncodedSlash | Backslash | ControlChar | BadEscape(error: UrlError)`, in the module `path` of the `router` package: why a request's path can't be matched to a route. `Found.BadPath` carries it. Documented in [src/path.kav](../../../../packages/router/src/path.kav) and the [router README](../../../../packages/router/README.md#refused-when-matching). The paths that cause each one are in [segments](../path-segments/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-why-refused](basic-why-refused.kav) | basic | positive | a match turns it into a reason |
| [forms-each-variant](forms-each-variant.kav) | forms | positive | the seven variants written by hand |
| n/a | layout | | Made by the tool from the other cases |
| n/a | inputs | | A union: its variants are shown in forms |
| n/a | types | | No generics |
| [edges-inside-found](edges-inside-found.kav) | edges | positive | matched inside Found.BadPath, down to the UrlError |
| n/a | nest | | Shown in edges-inside-found: patterns nested two deep |
| n/a | chain | | A union has no methods of its own |
| n/a | places | | Pure: no capability |
| n/a | mix | | Shown with url in edges-inside-found |
| [misuse-not-covered](misuse-not-covered.kav) | misuse | negative | a match missing two variants |
| [misuse-escape-as-text](misuse-escape-as-text.kav) | misuse | negative | text where a UrlError goes |
| n/a | fails | | Making one can't fail |
| n/a | attack | | The refusals are made by [segments](../path-segments/README.md) and [router-find](../router-find/README.md) |
| n/a | recipes | | Shown in [segments/recipes-file-name-of-a-download](../path-segments/recipes-file-name-of-a-download.kav) |
| n/a | stages | | Nothing in it is checked while compiling |
