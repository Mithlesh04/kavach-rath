# client.links.new

`links.new() -> Links`: no connections yet: each is made when a call first needs it. Keep one in the app's state and pass it to every `call` as `links:`. Documented in [the client README](../../../../packages/client/README.md), [guide 7](../../../../docs/guide/07-services.md#rules-to-follow-now) and [packages/client/src/links.kav](../../../../packages/client/src/links.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-new-set](basic-a-new-set.kav) | basic | positive | empty |
| n/a | forms | | one function form |
| n/a | layout | | made by the tool from other cases |
| [inputs-one-per-app](inputs-one-per-app.kav) | inputs | positive | two sets, apart (`Needs: net`) |
| n/a | types | | gives `Links` |
| [nest-in-a-record](nest-in-a-record.kav) | nest | positive | inside a record literal |
| n/a | chain | | covered by nest |
| n/a | places | | pure, no capability |
| n/a | edges | | takes nothing; empty is basic |
| [misuse-a-size](misuse-a-size.kav) | misuse | negative | an argument it doesn't take |
| n/a | fails | | never fails |
| n/a | attack | | nothing to attack |
| n/a | recipes | | `call` with `links:` |
| n/a | stages | | no `require` |
