# auth.jwt.JwtError

`jwt.JwtError = TooLarge | Malformed(reason: String) | WrongAlgorithm | UnknownKey | Unsupported(header: String) | BadSignature | Expired | NotYet | WrongIssuer | WrongAudience | CantSign(reason: String)`: why a token is refused, or can't be signed. None of them carries the token or its claims. Documented in [the auth README](../../../../packages/auth/README.md#signed-tokens-authjwt) and [packages/auth/src/jwt.kav](../../../../packages/auth/src/jwt.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-match-a-refusal](basic-match-a-refusal.kav) | basic | positive | `Expired` apart from the rest |
| [forms-every-variant](forms-every-variant.kav) | forms | positive | all eleven variants, printed |
| n/a | layout | | made by the tool from other cases |
| [edges-compared-with-fields](edges-compared-with-fields.kav) | edges | positive | equality looks at fields too |
| [misuse-match-misses-variants](misuse-match-misses-variants.kav) | misuse | negative | a `match` without `_` |

Where each variant comes from: `verify` (every refusal, with its attack), `sign` (`CantSign`). That no variant carries the token: `jwt-verify/attack-errors-carry-no-token`.
