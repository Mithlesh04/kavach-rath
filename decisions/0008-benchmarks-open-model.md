---
title: "0008. Benchmarks: an open load model, every framework at its best, results published"
nav_order: 8
parent: Decisions
---

{% raw %}
# 0008. Benchmarks: an open load model, every framework at its best, results published

- **Status:** Accepted
- **Date:** 2026-11-12

## Context

Speed is one of Rath's three promises, so it must be measured, not claimed. Most published framework benchmarks hide slow requests: their load tools wait for each answer before sending the next (a closed model), so a stalled server sends fewer requests and its stall barely shows (coordinated omission). The repository needs a place for benchmark servers and scripts, which is a new top-level folder.

## Decision

- **`benchmarks/`** holds the benchmark servers, one folder per framework, the load script, and published results. Scripts to run it follow the repository rule: `scripts/run-benchmarks.sh` and its `.ps1` twin.
- **Open model:** k6's `constant-arrival-rate` sends requests at a fixed rate whatever the server does, so a stall shows up as slow and failed requests. Reported: p50, p90, p99, p99.9, max, and failures, at several rates, and the highest rate each server holds with p99 under 10 ms and no failures.
- **Every framework at its best, on every core:** Rath built with `kavach build`; Go's `net/http`; Node's `node:http` and Fastify, each with one process per core (`cluster`); FastAPI under uvicorn with one worker per core. Later: Axum, ASP.NET Core, NestJS.
- **Same work:** `GET /plaintext` (`Hello, World!`) and `GET /json` (`{"message":"Hello, World!"}`), as the TechEmpower suite defines them. Rath keeps its defaults (security headers, request id, request log): it is measured as people will run it.
- **Published:** results with the machine, operating system, versions and commands, so anyone can run them again.

## Rejected

- **Closed-model tools** (`wrk`, `ab`) for the headline numbers: they hide stalls. `wrk2` corrects this, but k6 runs everywhere, including Windows.
- **Turning Rath's protections off** to win: the numbers would describe a server nobody should run.

## Consequences

Numbers from a laptop are for trends only; published comparisons come from a quiet machine with the load generator on another host.

{% endraw %}
