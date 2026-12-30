# Runs the HTTP benchmarks of decision 0008 for one framework: starts its
# server, sends open-model load with k6 to each route at each rate, saves
# k6's summaries, and stops the server (only the one it started).
# Usage: powershell -File scripts/run-benchmarks.ps1 <rath|go|node|fastify|fastapi> [rates] [duration]
#        powershell -File scripts/run-benchmarks.ps1 go "1000 5000" 20s
# Twin: scripts/run-benchmarks.sh (keep both in sync).
param(
    [Parameter(Mandatory = $true)][string]$Name,
    [string]$Rates = "1000 5000 20000",
    [string]$Duration = "30s"
)
$root = Split-Path -Parent $PSScriptRoot
$dir = Join-Path $root "benchmarks/http"
$out = Join-Path $root ("benchmarks/results/" + (Get-Date).ToUniversalTime().ToString("yyyy-MM-dd") + "/" + $Name)
New-Item -ItemType Directory -Force $out | Out-Null
$tmp = Join-Path ([System.IO.Path]::GetTempPath()) ("rath-bench-" + [guid]::NewGuid())
New-Item -ItemType Directory -Force $tmp | Out-Null
$exe = Join-Path $tmp "server.exe"

switch ($Name) {
    "rath"    { $port = 18080; Push-Location (Join-Path $dir "rath"); kavach build src/main.kav -o $exe; Pop-Location; $file = $exe; $argv = @() }
    "go"      { $port = 18081; Push-Location (Join-Path $dir "go"); go build -o $exe .; Pop-Location; $file = $exe; $argv = @() }
    "node"    { $port = 18082; $file = "node"; $argv = @((Join-Path $dir "node/server.mjs")) }
    "fastify" { $port = 18083; $file = "node"; $argv = @((Join-Path $dir "fastify/server.mjs")) }
    "fastapi" { $port = 18084; $file = "uvicorn"; $argv = @("app:app", "--host", "127.0.0.1", "--port", "$port", "--workers", "$env:NUMBER_OF_PROCESSORS", "--no-access-log", "--log-level", "warning") }
    default   { Write-Error "run-benchmarks: unknown framework $Name"; exit 2 }
}
$env:ADDR = "127.0.0.1:$port"
$wd = if ($Name -eq "fastapi") { Join-Path $dir "fastapi" } else { $root }
$server = if ($argv.Count -gt 0) { Start-Process -FilePath $file -ArgumentList $argv -WorkingDirectory $wd -PassThru -NoNewWindow } else { Start-Process -FilePath $file -WorkingDirectory $wd -PassThru -NoNewWindow }

try {
    $ready = $false
    for ($i = 0; $i -lt 60 -and -not $ready; $i++) {
        try { Invoke-WebRequest -UseBasicParsing "http://127.0.0.1:$port/json" -TimeoutSec 1 | Out-Null; $ready = $true } catch { Start-Sleep -Milliseconds 500 }
    }
    if (-not $ready) { Write-Error "run-benchmarks: $Name did not start"; exit 1 }
    # Warm up (JIT, caches, connections); not measured.
    k6 run --quiet -e TARGET="http://127.0.0.1:$port" -e ROUTE=json -e RATE=1000 -e DURATION=5s (Join-Path $dir "k6.js") | Out-Null
    foreach ($route in @("plaintext", "json")) {
        foreach ($rate in ($Rates -split " ")) {
            $file = Join-Path $out "$route-$rate.json"
            Write-Output "== $Name /$route at $rate/s for $Duration"
            k6 run --quiet -e TARGET="http://127.0.0.1:$port" -e ROUTE="$route" -e RATE="$rate" -e DURATION="$Duration" --summary-export $file (Join-Path $dir "k6.js") |
                Select-String -Pattern "http_req_duration|http_req_failed|iterations"
        }
    }
    Write-Output "run-benchmarks: summaries in $out"
} finally {
    # Node's cluster starts workers: stop the whole tree of the server we started.
    taskkill /PID $server.Id /T /F | Out-Null
    Remove-Item -Recurse -Force $tmp -ErrorAction SilentlyContinue
}
