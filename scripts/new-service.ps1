# Starts a new service from templates/service (decision 0010): copies it to
# a new folder, names it after the folder, and points its dependencies at
# this Rath checkout, or at a git URL with -Git.
# Usage: powershell -File scripts/new-service.ps1 <new-folder> [-Git <rath-repository-url>]
# Twin: scripts/new-service.sh (keep both in sync).
param(
    [Parameter(Mandatory = $true)][string]$Target,
    [string]$Git = ""
)
$rath = (Split-Path -Parent $PSScriptRoot) -replace '\\', '/'
if (Test-Path $Target) { Write-Error "new-service: $Target already exists"; exit 1 }

# The package name: the folder's name, lowercase, `-` and `.` as `_`.
$name = (Split-Path -Leaf $Target).ToLower() -replace '[.-]', '_'
if ($name -notmatch '^[a-z]') { Write-Error "new-service: the name must start with a letter: $name"; exit 1 }

New-Item -ItemType Directory -Force $Target | Out-Null
Copy-Item -Recurse -Force (Join-Path $rath "templates/service/*") $Target
Copy-Item -Force (Join-Path $rath "templates/service/.env.example"), (Join-Path $rath "templates/service/.gitignore") $Target
foreach ($junk in @("tests/found", ".kavach", "kavach_modules", "kavach.lock")) {
    $p = Join-Path $Target $junk
    if (Test-Path $p) { Remove-Item -Recurse -Force $p }
}

$toml = Join-Path $Target "kavach.toml"
$text = Get-Content -Raw $toml
$text = $text -replace '(?m)^name = "service"', "name = `"$name`""
if ($Git) {
    $text = $text -replace 'path = "\.\./\.\./packages/([a-z0-9_]*)"', "git = `"$Git`", dir = `"packages/`$1`""
} else {
    $text = $text -replace 'path = "\.\./\.\./packages/', "path = `"$rath/packages/"
}
[System.IO.File]::WriteAllText($toml, $text)
$readme = Join-Path $Target "README.md"
[System.IO.File]::WriteAllText($readme, ((Get-Content -Raw $readme) -replace '(?m)^# service$', "# $name"))

Write-Output "new-service: made $Target ($name)"
Write-Output "next: cd $Target; Copy-Item .env.example .env; kavach test"
