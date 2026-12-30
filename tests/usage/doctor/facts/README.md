# doctor.Facts

`pub(out) type Facts`: what was read from a machine: its system's name, each file's text (`none` where it couldn't be read: every one by default), the lines about known processor weaknesses and each core's frequency governor (`[]` by default). `read()` makes one from the machine; tests and cases make them by hand. Documented in [readme doctor](../../../../packages/doctor/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-only-the-system](basic-only-the-system.kav) | basic | positive | `Facts(os: "linux")`: nothing read, every finding `Unknown` |
| [forms-every-field](forms-every-field.kav) | forms | positive | every field named, from the fixture |
| [forms-changed-with-with](forms-changed-with-with.kav) | forms | positive | a copy with one reading changed |
| n/a | layout | | made by the tool from other cases |
| [edges-defaults](edges-defaults.kav) | edges | positive | the readings left out are `none` and `[]` |
| [misuse-a-number-for-a-reading](misuse-a-number-for-a-reading.kav) | misuse | negative | readings are the text Linux writes |
| [misuse-os-left-out](misuse-os-left-out.kav) | misuse | negative | `os` has no default |
