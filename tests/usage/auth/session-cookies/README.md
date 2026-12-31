# auth.session.cookies

`session.cookies(header: String) -> {String: String}`: the cookies of a `cookie` request header, by name; the first wins when a name comes twice. Documented in [the auth README](../../../../packages/auth/README.md#sealed-session-cookies-authsession) and [packages/auth/src/session.kav](../../../../packages/auth/src/session.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-read-a-header](basic-read-a-header.kav) | basic | positive | two cookies |
| n/a | forms | | one function form |
| n/a | layout | | made by the tool from other cases |
| [inputs-headers.cases.toml](inputs-headers.cases.toml) | inputs | positive, 8 rows | spaces, no space, an empty value, `=` in a value, empty, a piece without `=`, a name twice |
| n/a | types | | takes `String`, gives `{String: String}` |
| n/a | nest | | covered by chain |
| [chain-get-with-a-default](chain-get-with-a-default.kav) | chain | positive | `.get(…) ?? default` |
| n/a | places | | pure, no capability |
| n/a | edges | | empty and odd headers are inputs rows |
| [misuse-bytes-for-the-header](misuse-bytes-for-the-header.kav) | misuse | negative | `Bytes` instead of text |
| n/a | fails | | never fails |
| [attack-a-planted-second-cookie](attack-a-planted-second-cookie.kav) | attack | positive | the first of two same-named cookies |
| n/a | recipes | | `session-open/inputs-from-a-cookie-header` |
| n/a | stages | | no `require` |
