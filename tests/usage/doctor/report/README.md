# doctor.report

`report(findings: [Finding]) -> String`: the findings as text, one line each: the level as a word padded to nine characters, the name, `: ` and what was found; then, for each with them, its why and `fix: <command>` on lines indented by nine spaces. Its example is the contract: `report([Finding(name: "clock source", level: Level.Fine, found: "tsc")])` is `"fine     clock source: tsc\n"`. Documented in [readme doctor](../../../../packages/doctor/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-one-fine-setting](basic-one-fine-setting.kav) | basic | positive | the contract's example |
| n/a | forms | | one way to write it: a function with one argument |
| [inputs-findings-from-check](inputs-findings-from-check.kav) | inputs | positive | the findings `check` gives for one setting |
| [nest-its-lines](nest-its-lines.kav) | nest | positive | its lines counted |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 4 rows | no findings, why only, fix only, both |
| [edges-the-readme-lines](edges-the-readme-lines.kav) | edges | positive | the untuned server's report holds the lines the README shows |
| [misuse-a-level-given](misuse-a-level-given.kav) | misuse | negative | it takes findings |
| [attack-a-line-break-in-a-reading](attack-a-line-break-in-a-reading.kav) | attack | positive | a reading with a line break stays on its line |
| [recipes-printed-at-start](recipes-printed-at-start.kav) | recipes | positive | a service prints the problems only, at start |
