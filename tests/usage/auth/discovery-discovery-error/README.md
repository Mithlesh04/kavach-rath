# auth.discovery.DiscoveryError

`discovery.DiscoveryError = NotJson | Missing(field: String) | WrongIssuer | NotHttps(field: String) | NoCodeFlow | NoPkce`: why a provider's discovery document can't be used. Documented in [packages/auth/src/discovery.kav](../../../../packages/auth/src/discovery.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-why-a-document-is-refused](basic-why-a-document-is-refused.kav) | basic | positive | `WrongIssuer`, matched |
| [forms-every-variant](forms-every-variant.kav) | forms | positive | all six, printed |
| n/a | layout | | made by the tool from other cases |
| [edges-the-field-named](edges-the-field-named.kav) | edges | positive | equality looks at the field |
| [misuse-variant-without-its-field](misuse-variant-without-its-field.kav) | misuse | negative | `NotHttps()` |

Where each variant comes from: `discovery-read-provider` (fails and attack tables).
