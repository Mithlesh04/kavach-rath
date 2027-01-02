---
title: "Performance"
nav_order: 3
parent: Design
---

{% raw %}
# Performance

Speed is one of Rath's three promises. This page says where time goes, what Rath does about it, and how we prove it.

## Where Rath stands on Kavach

- **Native code, no garbage collector.** Kavach frees memory as soon as the last use ends (reference counting the compiler mostly removes), so there are no GC pauses and slow-request times stay close to normal ones.
- **Every core.** `http.serve` answers each connection on any core (`spawn cores`). Kavach measured a computing handler at 2.5–3.0 s instead of 18–20 s on one core, and a light one at 131–221 ms instead of 461–633 ms (32 clients × 200 requests, Windows, 24 cores).
- **Limits before work.** Oversized, slow and excess requests are refused by the server before Rath runs (`ServeLimits`). Under overload, requests past `max_in_flight` get `503` with `retry-after` straight away instead of waiting in a queue: load shedding.
- **Cheap refusals first.** Rath answers 404, 405, preflight and 401 before reading the body.
- **One function call per request** to reach a typed handler (see [architecture.md](architecture.html#typed-handlers)); the route tree is built once and only read after, so every core reads it with no lock.
- **HTTP/2 streams at once.** Each stream of a connection is answered on its own task, up to 100 (Kavach 06e8485).
- **Compression** (`app.compress()`): text answers above a size in brotli, zstd or gzip, never images, small or streamed answers.
- **JSON** through Kavach's JSON tape for parsing and `json.decode_value` for typed records.

## Planned

| Work | Why |
|---|---|
| An accept loop on every core (`SO_REUSEPORT`) | Today one task accepts and hands connections out |
| A per-request arena (Kavach spec 6.3) | Free all of a request's values in one step |
| `sendfile` for files | Zero-copy downloads |
| Route tree as flat arrays | Fewer dict lookups per segment |

## Measuring

Averages hide the slow requests that matter. Every benchmark:

- reports p50, p99, p99.9, p99.99 and the maximum, in an HdrHistogram;
- corrects for **coordinated omission**: the load generator sends at a fixed rate and counts the time a request *should* have started, so a stalled server can't hide its stall;
- runs Rath against Fastify, NestJS (on Fastify), FastAPI (uvicorn), Gin, Axum and ASP.NET Core on the same machine, with each framework's recommended production settings;
- covers plain text, JSON, one database query, many queries and an update (the TechEmpower set), plus an upload;
- is published with the machine, versions and commands, so anyone can run it again.

## The fast lane

For systems where microseconds cost money, such as trading, HTTP and JSON are not the hot path. Rath will add a **fast lane** next to its HTTP API, for binary protocols and market data. Most of it needs Kavach first ([kavach-needs.md](https://github.com/Mithlesh04/kavach-rath/blob/main/docs/kavach-needs.md)).

| Source of delay | Fast lane answer |
|---|---|
| The thread sleeps in `epoll_wait`, then an interrupt and the scheduler wake it | A pinned core busy-polls its network queue and never sleeps |
| Interrupts and timer ticks on the hot core | Isolated cores (`isolcpus`, `nohz_full`), interrupts moved elsewhere |
| A system call and a copy for each read | io_uring with registered buffers; kernel bypass (AF_XDP; Onload or DPDK through C interop) |
| Locks and queues between threads | Rings between cores with preallocated slots, handing a message over in nanoseconds |
| Allocation, locks and blocking calls in the hot path | **`hot` functions the compiler proves free of them** |
| Page faults, far memory | Memory prefaulted and locked at start, huge pages, NUMA-local memory |
| Logging in the hot path | Binary log entries into a ring, written by another core |

Research behind this: busy polling matters more than the I/O API (io_uring alone gave about 1.1× over epoll for networking, and SQPOLL's advantage disappeared once NAPI busy polling was on, [arXiv 2512.04859](https://arxiv.org/pdf/2512.04859)); tuned AF_XDP reached about 6.5 µs round trip between two servers ([arXiv 2402.10513](https://arxiv.org/pdf/2402.10513)).

Security stays on in the fast lane: checks done at compile time cost nothing at run time, risk checks are contracts of a few comparisons, and Rath never turns off CPU security fixes (`mitigations=off`) for speed. `rath doctor` will check a machine's settings and say what to change.

{% endraw %}
