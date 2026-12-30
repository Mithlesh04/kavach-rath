# client.links.Links.keep

`Links.keep(self, key: String, fresh: H2Client) -> H2Client`: keeps `fresh` for `key` and gives the connection to use. When a call at the same moment kept a working one first, that one is used; one that is going away is replaced. A connection no longer kept closes when its last call lets it go. Documented in [packages/client/src/links.kav](../../../../packages/client/src/links.kav). Every case but misuse needs a connection: `Needs: net`.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-keep-a-connection](basic-keep-a-connection.kav) | basic | positive | one kept |
| n/a | forms | | one method form |
| n/a | layout | | made by the tool from other cases |
| [inputs-two-services](inputs-two-services.kav) | inputs | positive | two keys |
| n/a | types | | takes `String` and `H2Client`, gives `H2Client` |
| n/a | nest | | covered by chain |
| [chain-the-connection-it-gives](chain-the-connection-it-gives.kav) | chain | positive | `.going_away()` of what it gives |
| n/a | places | | pure, no capability of its own |
| [edges-the-first-kept-wins](edges-the-first-kept-wins.kav) | edges | positive | the same key twice |
| [misuse-an-address-for-the-connection](misuse-an-address-for-the-connection.kav) | misuse | negative | text instead of a connection |
| n/a | fails | | never fails |
| n/a | attack | | nothing to attack |
| n/a | recipes | | `call` with `links:` |
| n/a | stages | | no `require` |
