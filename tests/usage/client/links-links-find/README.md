# client.links.Links.find

`Links.find(self, key: String) -> H2Client?`: the connection kept for `key`, unless the server is going away or the connection broke; `none` otherwise. `call` uses it to reuse a connection. Documented in [packages/client/src/links.kav](../../../../packages/client/src/links.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-nothing-kept](basic-nothing-kept.kav) | basic | positive | `none` in a new `Links` |
| n/a | forms | | one method form |
| n/a | layout | | made by the tool from other cases |
| [inputs-the-key-kept](inputs-the-key-kept.kav) | inputs | positive | its key and another (`Needs: net`) |
| n/a | types | | takes `String`, gives `H2Client?` |
| [nest-in-an-if-let](nest-in-an-if-let.kav) | nest | positive | inside `if let` |
| n/a | chain | | gives an optional; covered by nest |
| n/a | places | | pure, no capability |
| [edges-an-empty-key](edges-an-empty-key.kav) | edges | positive | `""` |
| [misuse-a-number-for-the-key](misuse-a-number-for-the-key.kav) | misuse | negative | a number for the key |
| n/a | fails | | never fails |
| n/a | attack | | nothing to attack |
| n/a | recipes | | `call` with `links:` |
| n/a | stages | | no `require` |
