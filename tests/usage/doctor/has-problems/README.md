# doctor.has_problems

`has_problems(findings: [Finding]) -> Bool`: whether any finding is a `Problem`: a reason to exit with an error, in a deploy check. Advice and unknown settings are not. Its examples are the contract. Documented in [readme doctor](../../../../packages/doctor/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-an-untuned-server](basic-an-untuned-server.kav) | basic | positive | the untuned server has problems |
| n/a | forms | | one way to write it: a function with one argument |
| [inputs-findings-made-by-hand](inputs-findings-made-by-hand.kav) | inputs | positive | the contract's examples: advice alone is no problem |
| [nest-in-an-if](nest-in-an-if.kav) | nest | positive | the condition that chooses the exit code |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 5 rows | no findings, fine, advice, unknown, and one problem among them |
| [misuse-one-finding](misuse-one-finding.kav) | misuse | negative | it takes a list |
| [recipes-a-deploy-check](recipes-a-deploy-check.kav) | recipes | positive | a deploy step prints the report and exits with 1 when there is a problem |
