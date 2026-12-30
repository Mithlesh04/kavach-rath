# auth.apikey.new_key

`apikey.new_key(prefix: String) -> NewKey`: a new API key, `prefix_` then 43 random characters (256 bits). `shown` goes to its owner once; `id` (the prefix and the first 8 random characters, safe to show in dashboards and logs) and `hash` (SHA-256, as 64 hex characters) are stored. `require not prefix.is_empty() and not prefix.contains(" ")`. Documented in [the auth README](../../../../packages/auth/README.md#api-keys-authapikey) and [packages/auth/src/apikey.kav](../../../../packages/auth/src/apikey.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-shown-once](basic-shown-once.kav) | basic | positive | the three fields and their lengths |
| n/a | forms | | one function form |
| n/a | layout | | made by the tool from other cases |
| [inputs-prefixes.cases.toml](inputs-prefixes.cases.toml) | inputs | positive, 4 rows | short and long prefixes |
| n/a | types | | takes `String`, gives `NewKey` |
| n/a | nest | | covered by chain |
| [chain-check-what-was-shown](chain-check-what-was-shown.kav) | chain | positive | into `check` |
| n/a | places | | pure, no capability |
| [edges-two-keys-differ](edges-two-keys-differ.kav) | edges | positive | two keys |
| [misuse-prefixes.cases.toml](misuse-prefixes.cases.toml) | misuse | failure, 2 rows | empty, a space: the `require` panics |
| [misuse-no-prefix](misuse-no-prefix.kav) | misuse | negative | the prefix left out |
| n/a | fails | | never fails |
| [attack-the-store-holds-no-key](attack-the-store-holds-no-key.kav) | attack | positive | the stored fields hold no key |
| n/a | recipes | | `apikey-check/recipes-find-and-check` |
| n/a | stages | | its `require` checks text: always checked while running (kavach 7.7) |
