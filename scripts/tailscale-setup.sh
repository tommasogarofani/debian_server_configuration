#!/usr/bin/env bash

set -Eeuo pipefail

if [[ "${EUID}" -ne 0 ]]; then
    printf 'Error: run this script as root or with sudo.\n' >&2
    exit 1
fi

command -v curl >/dev/null ||
    { printf 'Error: curl is required.\n' >&2; exit 1; }

curl -fsSL https://tailscale.com/install.sh | sh
tailscale up
tailscale status