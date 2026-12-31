# client.breaker.Breaker.is_open

`Breaker.is_open(self) -> Bool`: whether the breaker is open now (opened and not closed again by a success), for health pages and metrics. Documented in [packages/client/src/breaker.kav](../../../../packages/client/src/breaker.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-closed-then-open](basic-closed-then-open.kav) | basic | positive | before and after a failure |
| n/a | forms | | one method form |
| n/a | layout | | made by the tool from other cases |
| [inputs-several-services](inputs-several-services.kav) | inputs | positive | breakers in a list of records |
| n/a | types | | gives `Bool` |
| [nest-in-a-health-line](nest-in-a-health-line.kav) | nest | positive | inside an interpolation |
| n/a | chain | | gives a `Bool`; covered by nest |
| n/a | places | | pure, no capability |
| [edges-a-failed-trial](edges-a-failed-trial.kav) | edges | positive | after a failed trial |
| [edges-open-during-the-trial](edges-open-during-the-trial.kav) | edges | positive | open while the trial is out, closed after it succeeds |
| [misuse-given-a-time](misuse-given-a-time.kav) | misuse | negative | an argument it doesn't take |
| n/a | fails | | never fails |
| n/a | attack | | nothing to attack |
| n/a | recipes | | a health page: inputs |
| n/a | stages | | no `require` |
