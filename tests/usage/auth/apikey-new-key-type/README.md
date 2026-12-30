# auth.apikey.NewKey

`apikey.NewKey { shown: String, id: String, hash: String }`: a new API key: `shown` goes to its owner once; `id` and `hash` are stored. The folder is `apikey-new-key-type`, as `apikey-new-key` is the function `new_key`. Documented in [the auth README](../../../../packages/auth/README.md#api-keys-authapikey) and [packages/auth/src/apikey.kav](../../../../packages/auth/src/apikey.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-three-fields](basic-three-fields.kav) | basic | positive | the fields agree with each other |
| [forms-a-literal-and-made](forms-a-literal-and-made.kav) | forms | positive | a literal; `new_key` |
| n/a | layout | | made by the tool from other cases |
| [edges-a-fixture-with-the-wrong-hash](edges-a-fixture-with-the-wrong-hash.kav) | edges | positive | a literal isn't checked |
| [misuse-hash-left-out](misuse-hash-left-out.kav) | misuse | negative | a field left out |
