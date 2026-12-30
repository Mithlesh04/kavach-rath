# files.page_policy

`pub(out) const page_policy`: the content security policy an HTML page from the folder gets, `default-src 'self'; base-uri 'none'; form-action 'self'; frame-ancestors 'none'; object-src 'none'`. Its own scripts, styles and images; nothing from other sites; no framing ([package README](../../../../packages/files/README.md), [src/lib.kav](../../../../packages/files/src/lib.kav)).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-the-policy](basic-the-policy.kav) | basic | positive | its value |
| [forms.cases.toml](forms.cases.toml) | forms | positive, 2 rows | qualified and imported |
| [nest-a-page-gets-it](nest-a-page-gets-it.kav) | nest | positive | the policy on a page `serve` answers |
| [edges-an-empty-policy-means-the-default](edges-an-empty-policy-means-the-default.kav) | edges | positive | `policy: ""` gives it; another policy replaces it |
| [misuse-assign-the-policy](misuse-assign-the-policy.kav) | misuse | negative | a constant can't be assigned; `serve` takes `policy:` |
| n/a | inputs, chain | | a constant: it takes nothing |
| n/a | attack | | what it stops is a browser's to enforce; the page and SVG cases of [serve](../serve/README.md) check that it is sent |
