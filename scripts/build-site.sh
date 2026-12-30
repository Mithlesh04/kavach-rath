#!/bin/sh
# Builds the documentation site into .kavach/site/ from the docs, package
# READMEs and examples; with --publish, also pushes it to the gh-pages
# branch, which GitHub Pages serves (decision 0016). Needs Python 3.
# Usage: sh scripts/build-site.sh [--publish]
# Twin: scripts/build-site.ps1 (keep both in sync).

here=$(dirname "$0")
py=$(command -v python3 || command -v python) || { echo "build-site: needs Python 3" >&2; exit 2; }
exec "$py" "$here/build-site.py" "$@"
