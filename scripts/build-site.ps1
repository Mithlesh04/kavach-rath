# Builds the documentation site into .kavach/site/ from the docs, package
# READMEs and examples; with -Publish, also pushes it to the gh-pages
# branch, which GitHub Pages serves (decision 0016). Needs Python 3.
# Usage: powershell -File scripts/build-site.ps1 [-Publish]
# Twin: scripts/build-site.sh (keep both in sync).
param([switch]$Publish)
$py = (Get-Command python3 -ErrorAction SilentlyContinue).Source
if (-not $py) { $py = (Get-Command python -ErrorAction SilentlyContinue).Source }
if (-not $py) { Write-Error "build-site: needs Python 3"; exit 2 }
$script = Join-Path $PSScriptRoot "build-site.py"
if ($Publish) { & $py $script --publish } else { & $py $script }
exit $LASTEXITCODE
