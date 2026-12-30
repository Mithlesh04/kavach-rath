#!/bin/sh
# Starts a new service from templates/service (decision 0010): copies it to
# a new folder, names it after the folder, and points its dependencies at
# this Rath checkout, or at a git URL with --git.
# Usage: sh scripts/new-service.sh <new-folder> [--git <rath-repository-url>]
# Twin: scripts/new-service.ps1 (keep both in sync).

target=${1:?usage: new-service.sh <new-folder> [--git <url>]}
git_url=""
[ "$2" = "--git" ] && git_url=${3:?--git needs a URL}
# `pwd -W` gives `D:/…` in Git Bash on Windows, which Kavach reads; `pwd` elsewhere.
rath=$(cd "$(dirname "$0")/.." && (pwd -W 2>/dev/null || pwd)) || exit 2
[ -e "$target" ] && { echo "new-service: $target already exists" >&2; exit 1; }

# The package name: the folder's name, lowercase, `-` and `.` as `_`.
name=$(basename "$target" | tr 'A-Z' 'a-z' | tr '.-' '__')
case "$name" in [a-z]*) ;; *) echo "new-service: the name must start with a letter: $name" >&2; exit 1 ;; esac

mkdir -p "$target" && cp -r "$rath/templates/service/." "$target/" || exit 1
rm -rf "$target/tests/found" "$target/.kavach" "$target/kavach_modules" "$target/kavach.lock"

toml="$target/kavach.toml"
sed -i.bak "s/^name = \"service\"/name = \"$name\"/" "$toml"
if [ -n "$git_url" ]; then
    sed -i.bak "s#path = \"../../packages/\([a-z0-9_]*\)\"#git = \"$git_url\", dir = \"packages/\1\"#" "$toml"
else
    sed -i.bak "s#path = \"../../packages/#path = \"$rath/packages/#" "$toml"
fi
sed -i.bak "s/^# service$/# $name/" "$target/README.md"
rm -f "$toml.bak" "$target/README.md.bak"

echo "new-service: made $target ($name)"
echo "next: cd $target && cp .env.example .env && kavach test"
