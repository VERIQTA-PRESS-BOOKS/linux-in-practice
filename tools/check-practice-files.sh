#!/usr/bin/env bash
set -euo pipefail

repo_root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd -P)
workspace=$(bash "$repo_root/tools/start-lab.sh")
trap 'rm -rf -- "$workspace"' EXIT

[[ $(grep -c '^[^ ]* ERROR ' "$workspace/logs/service.log") == 2 ]]
cmp "$repo_root/practice-files/project/config/app.conf" "$workspace/project/config/app.conf"
tar -czf "$workspace/backup.tar.gz" -C "$workspace/backup-source" .
mkdir "$workspace/restore"
tar -xzf "$workspace/backup.tar.gz" -C "$workspace/restore"
cmp "$workspace/backup-source/settings.txt" "$workspace/restore/settings.txt"
cmp "$workspace/backup-source/notes.txt" "$workspace/restore/notes.txt"
printf '%s\n' 'PASS: workspace, log matches, practice file copy, and separate archive restore'
