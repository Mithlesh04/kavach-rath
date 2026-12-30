# doctor

Usage cases for the `doctor` package: what a Linux machine's settings mean for a service, and the command that changes each one that should change ([readme doctor](../../../packages/doctor/README.md)). No case reads the machine it runs on: `check`, `report` and `has_problems` are given `Facts` made by hand, many from the fixture [doctor_machines](../fixtures/doctor_machines.kav) (an untuned and a tuned server), and `read`'s cases run only the `check` stage. Cases count hand-written files plus table rows; a matrix counts once.

| Item | Kind | Cases | About |
|---|---|---|---|
| [level](level/README.md) | union | 5 | `doctor.Level`: fine, advice, problem, unknown |
| [finding](finding/README.md) | type | 6 | `doctor.Finding`: one setting, why it matters and the fix |
| [facts](facts/README.md) | type | 6 | `doctor.Facts`: what was read from a machine |
| [check](check/README.md) | function | 44, 1 matrix | `doctor.check`: every rule at, under and over its limit; security switches attacked |
| [has-problems](has-problems/README.md) | function | 10 | `doctor.has_problems`: a reason to stop a deploy |
| [report](report/README.md) | function | 11 | `doctor.report`: the findings as text |
| [read](read/README.md) | function | 7 | `doctor.read`: this machine's facts (check stage only) |

## Open questions

- **Testing `read` itself.** No case may read the machine it runs on. A fake of `/proc` and `/sys` would let `read` be checked end to end; until then its cases only compile.
- **Names in the report.** Some cases print a finding's name as the code writes it (`swappiness (vm.swappiness)`, `listen backlog (net.core.somaxconn)`); the README's tables use shorter names. Should the README list the names exactly?
- **Option names in other cases.** Kernel options are case-sensitive, and `check` matches them exactly, so `MITIGATIONS=OFF` is not counted as a fix turned off. The README doesn't say; no case relies on it.
