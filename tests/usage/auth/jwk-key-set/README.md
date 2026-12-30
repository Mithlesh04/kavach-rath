# auth.jwk.KeySet

`jwk.KeySet { keys: [Key], skipped: [String] }`: the keys `read_set` read from a key set, and why each skipped key was skipped. Documented in [packages/auth/src/jwk.kav](../../../../packages/auth/src/jwk.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-keys-and-skipped](basic-keys-and-skipped.kav) | basic | positive | both fields |
| [forms-a-literal-and-read](forms-a-literal-and-read.kav) | forms | positive | from `read_set`; as a literal |
| n/a | layout | | made by the tool from other cases |
| [edges-empty-literal](edges-empty-literal.kav) | edges | positive | no keys |
| [misuse-skipped-left-out](misuse-skipped-left-out.kav) | misuse | negative | a field left out |
