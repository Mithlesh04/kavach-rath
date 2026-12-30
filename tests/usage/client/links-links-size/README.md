# client.links.Links.size

`Links.size(self) -> Int`: how many connections are kept. Documented in [packages/client/src/links.kav](../../../../packages/client/src/links.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-empty](basic-empty.kav) | basic | positive | a new `Links` |
| n/a | forms | | one method form |
| n/a | layout | | made by the tool from other cases |
| [inputs-calls-from-many-tasks](inputs-calls-from-many-tasks.kav) | inputs | positive | five tasks' calls share one (`Needs: net`) |
| n/a | types | | gives `Int` |
| [nest-in-a-metric-line](nest-in-a-metric-line.kav) | nest | positive | inside an interpolation |
| n/a | chain | | gives an `Int`; covered by nest |
| n/a | places | | pure, no capability |
| [edges-a-key-kept-twice](edges-a-key-kept-twice.kav) | edges | positive | one key, two connections (`Needs: net`) |
| [misuse-given-a-key](misuse-given-a-key.kav) | misuse | negative | an argument it doesn't take |
| n/a | fails | | never fails |
| n/a | attack | | nothing to attack |
| n/a | recipes | | a health page: nest |
| n/a | stages | | no `require` |
