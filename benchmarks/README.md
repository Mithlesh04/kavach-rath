# Benchmarks

How fast Rath is, measured the same way for every framework ([decision 0008](../docs/decisions/0008-benchmarks-open-model.md)).

## Method

- **Open model:** k6 sends requests at a fixed rate whatever the server does (`constant-arrival-rate`), so a stall shows up as slow or failed requests instead of hiding (coordinated omission).
- **Reported:** p50, p90, p99, p99.9, max and failures, at several rates; and the highest rate each server holds with p99 under 10 ms and no failures.
- **Same work:** `GET /plaintext` and `GET /json`, as TechEmpower defines them.
- **Every framework at its best, on every core;** Rath with its defaults on (security headers, request ids).
- A 5-second warm-up, not measured, before each server's runs.

## Servers

| Folder | Framework | Setup |
|---|---|---|
| [http/rath](http/rath/) | Rath | `kavach build` (native) |
| [http/go](http/go/) | Go `net/http` | none |
| [http/node](http/node/) | Node `node:http`, a process per core | none |
| [http/fastify](http/fastify/) | Fastify, a process per core | `npm install` in its folder |
| [http/fastapi](http/fastapi/) | FastAPI on uvicorn, a worker per core | `pip install -r requirements.txt` |

The load script is [http/k6.js](http/k6.js).

## Running

```
sh scripts/run-benchmarks.sh go "1000 5000 20000" 30s
powershell -File scripts/run-benchmarks.ps1 rath "1000 5000 20000" 30s
```

Summaries go to `benchmarks/results/<date>/<framework>/`.

## Results

None published yet: published results will come from a quiet machine with the load generator on another host, with the machine, versions and commands written beside them.

### First look (2026-11-12, a laptop: trends only)

Windows 11, 24 cores, k6 2.2 on the same machine; Rath and Kavach built from Kavach commit cb4448c; 15-second runs of `GET /json`.

| Server | 5,000 requests/s offered | p50 | p99 |
|---|---|---|---|
| Go `net/http` | held 5,000/s, no failures | under 1 ms | 2–3 ms |
| Kavach `http.serve`, bare | held about 4,865/s | 37 ms | 262 ms |
| Rath on `http.serve` | held about 4,850/s | 41 ms | 204 ms |

What it says: **Rath adds almost nothing on top of Kavach's server; the ceiling is in `http.serve`**, which saturates near 4,900 requests a second where Go holds 5,000 with a p99 of 2–3 ms. At 1,000/s Rath answered with p50 0.6 ms and p99 2.3 ms. At 20,000/s every server failed on this laptop, where the load generator shares the machine, so that rate says nothing. The server's limit is reported to Kavach with a repro ([kavach-needs](../docs/kavach-needs.md), K17); Rath's numbers are run again when it is fixed.

### Second look (2026-11-14, the same laptop, busy: trends only)

Rath built from Kavach commit 6bb6a86, which stopped a socket read from spinning on Windows. Go at the same time, on the same busy machine; 15-second runs of `GET /json`.

| Server | Offered | p50 | p99 | p99.9 | Failed |
|---|---|---|---|---|---|
| Rath | 1,000/s | under 0.6 ms | 1.0 ms | 1.4 ms | none |
| Go `net/http` | 1,000/s | under 0.6 ms | 0.6 ms | 1.3 ms | none |
| Rath | 5,000/s, held | 0.7 ms | 24 ms | 51 ms | 0.12% |
| Go `net/http` | 5,000/s, held | under 1 ms | 2.6 ms | 48 ms | 0.07% |

Rath now holds 5,000/s, with a p50 of 0.7 ms instead of 41 ms. What is left is the slow tail at 5,000/s: p99 24 ms against Go's 2.6 ms. Both dropped a few requests because other programs were busy on the machine; the quiet-machine run is still to do.
