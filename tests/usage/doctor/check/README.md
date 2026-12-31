# doctor.check

`check(f: Facts, latency: Bool = false) -> [Finding]`: what a machine's facts mean. On Linux, a finding for each of the six settings for any service (open files, listen backlog, half-open connections, ports for calls out, clock source, CPU security fixes); with `latency: true`, also the five where microseconds count (frequency governor, isolated cores, busy polling, swappiness, transparent huge pages). On any other system, one `Unknown` finding. A setting that can't be read is `Unknown`, not a problem. Pure: give it `Facts` made by hand. Its examples are the contract. Documented in [readme doctor](../../../../packages/doctor/README.md#the-checks). Cases use the fixture [doctor_machines](../../fixtures/doctor_machines.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-an-untuned-server](basic-an-untuned-server.kav) | basic | positive | the package's test machine: two problems, three fine |
| [forms-with-and-without-latency](forms-with-and-without-latency.kav) | forms | positive | 6 findings, or 11 with `latency: true`; 1 off Linux |
| [inputs-facts-from-a-function](inputs-facts-from-a-function.kav) | inputs | positive | facts from the fixture, changed with `with` |
| [nest-a-count-of-problems](nest-a-count-of-problems.kav) | nest | positive | its findings filtered inside an interpolation |
| [chain-into-report](chain-into-report.kav) | chain | positive | its findings written by `report` |
| [mix.matrix.toml](mix.matrix.toml) | mix | full matrix | each setting read fine, off, and not readable |
| [edges-thresholds.cases.toml](edges-thresholds.cases.toml) | edges | positive, 20 rows | each limit at, under and over it, and what is found |
| [edges-unreadable.cases.toml](edges-unreadable.cases.toml) | edges | positive, 6 rows | readings that aren't what Linux writes are `Unknown` |
| [edges-a-tuned-server](edges-a-tuned-server.kav) | edges | positive | every setting fine, no why and no fix |
| [edges-not-linux](edges-not-linux.kav) | edges | positive | one `Unknown` finding naming the system |
| [edges-the-names-in-order](edges-the-names-in-order.kav) | edges | positive | every finding's name, exactly, in order |
| [misuse-latency-as-text](misuse-latency-as-text.kav) | misuse | negative | `latency` is a `Bool` |
| [misuse-facts-left-out](misuse-facts-left-out.kav) | misuse | negative | it checks the facts it is given; it reads nothing itself |
| n/a | fails | | it never fails: what can't be read is `Unknown` |
| [attack-a-vulnerable-processor](attack-a-vulnerable-processor.kav) | attack | positive | a clean command line doesn't hide a weakness the kernel calls `Vulnerable` |
| [attack-a-switch-among-many](attack-a-switch-among-many.kav) | attack | positive | `nopti` among many options, after tabs, is found |
| [attack-every-switch-off.cases.toml](attack-every-switch-off.cases.toml) | attack | positive, 6 rows | each kind of option that turns a fix off is a problem |
| [recipes-advice-for-a-low-latency-box](recipes-advice-for-a-low-latency-box.kav) | recipes | positive | what to change on a box for a trading service |
