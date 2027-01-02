---
title: "doctor"
nav_order: 7
parent: API
---

{% raw %}
# doctor

What a Linux machine's settings mean for a service, and the command that changes each one that should change: the checks behind `rath doctor` ([roadmap](../roadmap.html), phase 4). A foundation package: it never uses `rath`.

```kavach
use doctor

fn main() uses Fs.read, Console {
    print(doctor.report(doctor.check(doctor.read(), latency: true)))
}
```

```
problem  open files (this process): 1024, want at least 65536
         each connection and file holds one; past the limit, new connections fail
         fix: LimitNOFILE=65536 in the service's systemd unit; without systemd, raise nofile in /etc/security/limits.conf (ulimit -n can't pass the hard limit), then ulimit -n 65536 before it starts
advice   listen backlog (net.core.somaxconn): 128, want at least 4096
         connections arriving at once past it are dropped
         fix: sysctl -w net.core.somaxconn=4096
fine     clock source: tsc
problem  CPU security fixes: off (mitigations=off meltdown spectre_v2)
         ...
```

Run it as the service runs (the same user, the same systemd unit): the open-files limit it reads is its own process's. The fixes need root (`sudo`). Changes made with `sysctl -w` last until the machine restarts; keep them in a file in `/etc/sysctl.d/`.

## The checks

| Setting | Read from | Fine when | Why it matters |
|---|---|---|---|
| Open files | `/proc/self/limits` | At least 65,536 (below 4,096 is a problem) | Each connection holds one |
| Listen backlog | `net.core.somaxconn` | At least 4,096 | Connections arriving at once past it are dropped |
| Half-open connections | `net.ipv4.tcp_max_syn_backlog` | At least 4,096 | New connections past it wait or are dropped |
| Ports for calls out | `net.ipv4.ip_local_port_range` | At least 28,000 ports | Each call out to a service or database holds one. Widening the range? Reserve your services' own ports (`ip_local_reserved_ports`) |
| Clock source | `clocksource0/current_clocksource` | The processor's own counter: `tsc`, `kvm-clock` or Hyper-V's on x86, `arch_sys_counter` on ARM, and RISC-V's, POWER's and IBM Z's | Every request reads the clock, for logs and metrics |
| CPU security fixes | `cpu/vulnerabilities/*` and `/proc/cmdline` | On: no weakness the kernel calls `Vulnerable`, and no option that turns a fix off (`mitigations=off`, `pti=off`, `spectre_v2=off`, …); otherwise a problem | Another program could read this one's memory. Rath never turns them off for speed. Kernel options are matched exactly, as the kernel reads them: `MITIGATIONS=OFF` turns nothing off, so it isn't counted |

With `latency: true`, for systems where microseconds count ([the fast lane](../design/performance.html#the-fast-lane)):

| Setting | Read from | Fine when | Why it matters |
|---|---|---|---|
| CPU frequency governor | the `scaling_governor` of each core online, isolated ones too | `performance` on every core | A core that slows down when idle takes time to speed up |
| Isolated cores | `/sys/devices/system/cpu/isolated` | Some | Otherwise the kernel runs other work on every core |
| Busy polling | `net.core.busy_read`, `busy_poll` | Both above 0 | Otherwise a read sleeps until an interrupt wakes it |
| Swappiness | `vm.swappiness` | 10 or less | A page read back from disk takes milliseconds |
| Transparent huge pages | `transparent_hugepage/enabled` | `madvise` or `never` | With `always`, the kernel may stop the program to gather huge pages |

A setting that can't be read is `unknown`, not a problem. On a system other than Linux, `check` gives one `unknown` finding.

| Function | What |
|---|---|
| `read()` | This machine's facts: the text of each file above (`uses Fs.read`) |
| `check(facts, latency: false)` | A `Finding` for each setting: its name, `Level` (`Fine`, `Advice`, `Problem`, `Unknown`), what was found, why it matters and the fix |
| `report(findings)` | The findings as text, one line each: a line break in a reading is written as a space |
| `has_problems(findings)` | Whether any is a problem: a reason to exit with an error, in a deploy check |

`check` and the rules are pure: give them `Facts` made by hand to test a rule, as `src/lib.test.kav` does.

**The names in a report** are these, exactly, in this order: `open files (this process)`, `listen backlog (net.core.somaxconn)`, `half-open connections (net.ipv4.tcp_max_syn_backlog)`, `ports for calls out (net.ipv4.ip_local_port_range)`, `clock source`, `CPU security fixes`, and with `latency: true` also `CPU frequency governor`, `isolated cores`, `busy polling (net.core.busy_read, busy_poll)`, `swappiness (vm.swappiness)` and `transparent huge pages`. On a machine that isn't Linux the one finding is `system`.

## Capabilities

`Fs.read`, for `read` only: it reads `/proc` and `/sys`. Grant it in `kavach.toml`: `doctor = { …, can = ["Fs.read"] }`.

| File | What |
|---|---|
| [src/lib.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/doctor/src/lib.kav) | The facts, the rules, the report, reading a machine |
| [src/lib.test.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/doctor/src/lib.test.kav) | An untuned server, and this machine |

{% endraw %}
