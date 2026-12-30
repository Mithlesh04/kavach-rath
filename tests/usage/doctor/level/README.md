# doctor.Level

`pub(out) type Level = Fine | Advice | Problem | Unknown`: how a setting stands. `Problem` is a reason to exit with an error; a setting that can't be read is `Unknown`, never a problem. `report` writes each as `fine`, `advice`, `problem` or `unknown`. Documented in [readme doctor](../../../../packages/doctor/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-of-a-finding](basic-of-a-finding.kav) | basic | positive | the level of a finding, compared |
| [forms-every-variant](forms-every-variant.kav) | forms | positive | the four variants, printed |
| n/a | layout | | made by the tool from other cases |
| [mix-counted-by-level](mix-counted-by-level.kav) | mix | positive | findings counted per level with a `match` |
| [edges-as-report-writes-it](edges-as-report-writes-it.kav) | edges | positive | each level's word in a report line |
| [misuse-a-match-missing-unknown](misuse-a-match-missing-unknown.kav) | misuse | negative | a `match` covers all four |
