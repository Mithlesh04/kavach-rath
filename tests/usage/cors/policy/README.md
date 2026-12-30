# cors.Policy

`cors.Policy { origins: [String], credentials: Bool = false, headers: [String] = ["content-type", "authorization"], expose: [String] = [], max_age: Int = 7_200 }`: which other sites' pages may call the API from a browser. `origins` holds exact origins, subdomain patterns (`https://*.example.com`) or `*`. Documented in the [cors README](../../../../packages/cors/README.md), [src/lib.kav](../../../../packages/cors/src/lib.kav) and [guide 5](../../../../docs/guide/05-security.md#cors). It is checked by [check](../check/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-one-site](basic-one-site.kav) | basic | positive | one site, and the safe defaults |
| [forms-every-field](forms-every-field.kav) | forms | positive | every field by name |
| [forms-with](forms-with.kav) | forms | positive | a changed copy with `with` |
| [forms-origins-from-settings](forms-origins-from-settings.kav) | forms | positive | origins split from a setting's text |
| n/a | layout | | Made by the tool from the other cases |
| n/a | inputs | | A record: its fields are shown in forms |
| n/a | types | | No generics |
| n/a | nest | | Shown in [check/nest-allows-after-check](../check/nest-allows-after-check.kav) |
| n/a | chain | | A record without methods of its own |
| n/a | places | | Pure: no capability |
| n/a | mix | | Shown in forms-origins-from-settings |
| [edges-no-origins](edges-no-origins.kav) | edges | positive | no origins: no site may call |
| [misuse-no-origins](misuse-no-origins.kav) | misuse | negative | origins left out |
| [misuse-origin-as-text](misuse-origin-as-text.kav) | misuse | negative | one origin as text instead of a list |
| n/a | fails | | Making one can't fail; an unsafe one is refused by [check](../check/README.md) |
| n/a | attack | | Attacks are refused by [allows](../allows/README.md), [headers](../headers/README.md) and [preflight](../preflight/README.md) |
| n/a | recipes | | Shown in [allows/recipes-gate-a-browser-call](../allows/recipes-gate-a-browser-call.kav) |
| n/a | stages | | Nothing in it is checked while compiling |
