# auth.jwk.JwkError

`jwk.JwkError = NotJson | NoUsableKeys(skipped: [String])`: why a key set can't be used. `NoUsableKeys` names each key skipped and why, so an empty set says why. Documented in [packages/auth/src/jwk.kav](../../../../packages/auth/src/jwk.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-why-a-set-is-unusable](basic-why-a-set-is-unusable.kav) | basic | positive | both reasons, matched |
| [forms-both-variants](forms-both-variants.kav) | forms | positive | made directly, compared |
| n/a | layout | | made by the tool from other cases |
| [edges-nothing-skipped](edges-nothing-skipped.kav) | edges | positive | `NoUsableKeys(skipped: [])` |
| [misuse-match-misses-one](misuse-match-misses-one.kav) | misuse | negative | a `match` without `NoUsableKeys` |
