# doctor.read

`read() -> Facts uses Fs.read`: this machine's facts: the text of each file in `/proc` and `/sys` the checks need, each core's governor and the kernel's list of processor weaknesses. On a system other than Linux, only its name. The open-files limit is this process's own. Needs `Fs.read`, granted as `doctor = { …, can = ["Fs.read"] }`. Documented in [readme doctor](../../../../packages/doctor/README.md).

Usage cases never read the machine they run on ([format](../../format.md)), so every case here runs only the `check` stage (`Stages: check`): it shows the code compiles, or is refused, and never calls `read`. What the checks make of the readings is in [check](../check/README.md), with `Facts` made by hand.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-the-readme-program](basic-the-readme-program.kav) | basic | positive | the README's program: read, check, report |
| n/a | forms | | one way to write it: a function with no arguments |
| n/a | inputs | | it takes no arguments; its input is the machine |
| [nest-inside-check](nest-inside-check.kav) | nest | positive | called as `check`'s argument |
| [places-in-a-test](places-in-a-test.kav) | places | positive | a test that says `uses Fs.read` |
| [places-in-a-task](places-in-a-task.kav) | places | positive | read in a spawned task |
| [places-in-a-handler](places-in-a-handler.kav) | places | positive | an operator's route that reports this machine |
| n/a | edges | | its edges are the machine's own files, which no case reads; the readings' edges are in [check](../check/README.md) |
| [misuse-without-fs-read](misuse-without-fs-read.kav) | misuse | negative | a `pub fn` that calls it must say `uses Fs.read` |
| [misuse-a-path-given](misuse-a-path-given.kav) | misuse | negative | it takes no path: it reads the files it needs |
