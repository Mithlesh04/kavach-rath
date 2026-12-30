#!/bin/sh
# Runs the HTTP benchmarks of decision 0008 for one framework: starts its
# server, sends open-model load with k6 to each route at each rate, saves
# k6's summaries, and stops the server (only the one it started).
# Usage: sh scripts/run-benchmarks.sh <rath|go|node|fastify|fastapi> [rates] [duration]
#        sh scripts/run-benchmarks.sh go "1000 5000" 20s
# Twin: scripts/run-benchmarks.ps1 (keep both in sync).
# Needs k6; fastify needs `npm install` in its folder, fastapi a pip install,
# rath a native Kavach build (`kavach build`).

name=${1:?usage: run-benchmarks.sh <rath|go|node|fastify|fastapi> [rates] [duration]}
rates=${2:-"1000 5000 20000"}
duration=${3:-30s}
cd "$(dirname "$0")/.." || exit 2
dir=benchmarks/http
out=benchmarks/results/$(date -u +%Y-%m-%d)/$name
mkdir -p "$out"
tmp=$(mktemp -d) || exit 2

case "$name" in
    rath)    port=18080; (cd $dir/rath && kavach build src/main.kav -o "$tmp/server") || exit 1
             ADDR=127.0.0.1:$port "$tmp/server" & ;;
    go)      port=18081; (cd $dir/go && go build -o "$tmp/server" .) || exit 1
             ADDR=127.0.0.1:$port "$tmp/server" & ;;
    node)    port=18082; ADDR=127.0.0.1:$port node $dir/node/server.mjs & ;;
    fastify) port=18083; ADDR=127.0.0.1:$port node $dir/fastify/server.mjs & ;;
    fastapi) port=18084; (cd $dir/fastapi && exec uvicorn app:app --host 127.0.0.1 --port $port \
                 --workers "$(nproc 2>/dev/null || echo 4)" --no-access-log --log-level warning) & ;;
    *) echo "run-benchmarks: unknown framework $name" >&2; exit 2 ;;
esac
pid=$!
trap 'kill $pid 2>/dev/null; rm -rf "$tmp"' EXIT

# Wait up to 30 s for the server to answer.
i=0
until curl -s -o /dev/null "http://127.0.0.1:$port/json"; do
    i=$((i + 1)); [ $i -ge 60 ] && { echo "run-benchmarks: $name did not start" >&2; exit 1; }
    sleep 0.5
done

# Warm up (JIT, caches, connections); not measured.
k6 run --quiet -e TARGET="http://127.0.0.1:$port" -e ROUTE=json -e RATE=1000 -e DURATION=5s $dir/k6.js >/dev/null 2>&1

# Routes without their leading `/`: Git Bash on Windows would turn `/json` into a path.
for route in plaintext json; do
    for rate in $rates; do
        file="$out/$route-$rate.json"
        echo "== $name /$route at $rate/s for $duration"
        k6 run --quiet -e TARGET="http://127.0.0.1:$port" -e ROUTE="$route" -e RATE="$rate" \
            -e DURATION="$duration" --summary-export "$file" $dir/k6.js | grep -E 'http_req_duration|http_req_failed|iterations'
    done
done
echo "run-benchmarks: summaries in $out"
