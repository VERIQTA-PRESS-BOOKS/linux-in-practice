#!/usr/bin/env bash
set -euo pipefail

url=${1:-http://127.0.0.1:8080/}
if [[ ! $url =~ ^http://127[.]0[.]0[.]1:[0-9]{1,5}(/[^[:space:]]*)?$ ]]; then
    printf '%s\n' 'Use a loopback URL with a port, for example http://127.0.0.1:8080/.' >&2
    exit 2
fi
if ! curl --noproxy '*' --fail --silent --show-error --max-time 5 \
    --output /dev/null "$url"; then
    printf 'FAILED: %s\n' "$url" >&2
    exit 1
fi
printf 'OK: %s\n' "$url"
