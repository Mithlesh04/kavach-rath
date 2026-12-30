# auth.session.cookie_safe

`session.cookie_safe(text: String) -> Bool`: whether `text` can be a cookie's value without quoting (RFC 6265): not empty, and no spaces, `;`, `,`, `"`, `\` or control characters. A cookie's name must also have no `=`, which `set_cookie` requires. Documented in [packages/auth/src/session.kav](../../../../packages/auth/src/session.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-the-contract-examples](basic-the-contract-examples.kav) | basic | positive | the contract's four examples |
| n/a | forms | | one function form |
| n/a | layout | | made by the tool from other cases |
| [inputs-a-sealed-value](inputs-a-sealed-value.kav) | inputs | positive | what `seal` gives |
| n/a | types | | takes `String`, gives `Bool` |
| [nest-check-before-set-cookie](nest-check-before-set-cookie.kav) | nest | positive | inside `if not` |
| n/a | chain | | gives a `Bool`; covered by nest |
| n/a | places | | pure, no capability |
| [edges-characters.cases.toml](edges-characters.cases.toml) | edges | positive, 12 rows | each character it refuses, and three it takes |
| [misuse-bytes-for-the-text](misuse-bytes-for-the-text.kav) | misuse | negative | `Bytes` instead of text |
| n/a | fails | | never fails |
| [attack-header-splitting.cases.toml](attack-header-splitting.cases.toml) | attack | positive, 4 rows | an attribute, a second header, a comma, CR LF |
| n/a | recipes | | used by `set_cookie`'s `require` |
| n/a | stages | | no `require` |
