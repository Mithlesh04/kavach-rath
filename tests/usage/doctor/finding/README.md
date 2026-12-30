# doctor.Finding

`pub(out) type Finding { name, level, found, why = "", fix = "" }`: one setting: its name, how it stands, what was found, why it matters and the command that changes it (both empty when it is fine). `check` gives them; `report` writes them. Documented in [readme doctor](../../../../packages/doctor/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-from-check](basic-from-check.kav) | basic | positive | the fields of one finding `check` gives |
| [forms-why-and-fix-left-out](forms-why-and-fix-left-out.kav) | forms | positive | made by name, with `why` and `fix` taking `""` |
| [forms-all-fields](forms-all-fields.kav) | forms | positive | every field named, then reported |
| n/a | layout | | made by the tool from other cases |
| [edges-empty-text](edges-empty-text.kav) | edges | positive | empty name and found still make a line |
| [misuse-level-as-text](misuse-level-as-text.kav) | misuse | negative | the level is a `Level` |
| [misuse-found-left-out](misuse-found-left-out.kav) | misuse | negative | `found` has no default |
