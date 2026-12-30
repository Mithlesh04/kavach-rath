# auth.apikey.check

`apikey.check(given: String, hash: String) -> Bool`: whether `given` is the key whose hash is `hash`, compared in constant time. Only the hash is stored, so a leaked database leaks no keys. Documented in [the auth README](../../../../packages/auth/README.md#api-keys-authapikey) and [packages/auth/src/apikey.kav](../../../../packages/auth/src/apikey.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-right-and-wrong](basic-right-and-wrong.kav) | basic | positive | its key and another |
| n/a | forms | | one function form |
| n/a | layout | | made by the tool from other cases |
| n/a | inputs | | two texts; each kind of given key is an edges row |
| n/a | types | | takes `String`s, gives `Bool` |
| [nest-in-a-filter](nest-in-a-filter.kav) | nest | positive | inside `filter` |
| n/a | chain | | gives a `Bool`; covered by nest |
| n/a | places | | pure, no capability |
| [edges-near-misses.cases.toml](edges-near-misses.cases.toml) | edges | positive, 5 rows | a space, one character short, the id, empty, capitals |
| [edges-the-arguments-swapped](edges-the-arguments-swapped.kav) | edges | positive | hash and key swapped: `false` |
| [misuse-hash-left-out](misuse-hash-left-out.kav) | misuse | negative | the hash left out |
| [misuse-hashing-by-hand](misuse-hashing-by-hand.kav) | misuse | negative | `apikey.hash_of` is `pub`, not `pub(out)` |
| n/a | fails | | never fails |
| [attack-the-hash-as-the-key](attack-the-hash-as-the-key.kav) | attack | positive | a leaked hash used as the key |
| [recipes-find-and-check](recipes-find-and-check.kav) | recipes | positive | find by id, then check |
| n/a | stages | | no `require` |
