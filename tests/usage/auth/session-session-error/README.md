# auth.session.SessionError

`session.SessionError = Malformed | Tampered | Expired | WrongPurpose`: why a sealed value can't be opened. Documented in [packages/auth/src/session.kav](../../../../packages/auth/src/session.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-match-why](basic-match-why.kav) | basic | positive | `Expired` from `open`, matched |
| [forms-every-variant](forms-every-variant.kav) | forms | positive | all four, printed |
| n/a | layout | | made by the tool from other cases |
| [edges-compared](edges-compared.kav) | edges | positive | equality |
| [misuse-match-misses-one](misuse-match-misses-one.kav) | misuse | negative | a `match` that misses two |

Where each variant comes from: `open` (edges and attack cases).
