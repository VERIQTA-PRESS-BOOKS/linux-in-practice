#!/usr/bin/env bash
set -euo pipefail

repo_root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd -P)
workspace=$(mktemp -d "${TMPDIR:-/tmp}/linux-in-practice.XXXXXXXX")
cp -R -- "$repo_root/practice-files/." "$workspace/"
printf '%s\n' "$workspace"
