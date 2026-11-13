#!/usr/bin/env bash

set -Eeuo pipefail

usage() {
    cat <<'EOF'
Usage: syncthing_setup.sh [--user USER]

Install Syncthing and enable its per-user systemd service.
EOF
}

fail() {
    printf 'Error: %s\n' "$*" >&2
    exit 1
}

target_user="${SUDO_USER:-}"

while (($# > 0)); do
    case "$1" in
        --user)
            (($# >= 2)) || fail "--user requires a username"
            target_user="$2"
            shift 2
            ;;
        --help|-h)
            usage
            exit 0
            ;;
        *)
            usage >&2
            fail "unknown option: $1"
            ;;
    esac
done

[[ "${EUID}" -eq 0 ]] || fail "run this script as root or with sudo"
[[ -n "${target_user}" ]] || fail "unable to determine a non-root target user; use --user"
id "${target_user}" >/dev/null 2>&1 || fail "user does not exist: ${target_user}"
[[ "${target_user}" != "root" ]] || fail "Syncthing must run as a non-root user"
command -v apt-get >/dev/null || fail "apt-get is required"
command -v systemctl >/dev/null || fail "systemctl is required"

apt-get update
DEBIAN_FRONTEND=noninteractive apt-get install --yes \
    ca-certificates \
    curl \
    gnupg

command -v curl >/dev/null || fail "curl installation failed"
command -v gpg >/dev/null || fail "gpg installation failed"

install -d -o root -g root -m 0755 /etc/apt/keyrings
curl --fail --silent --show-error --location \
    https://syncthing.net/release-key.txt |
    gpg --dearmor --yes --output /etc/apt/keyrings/syncthing-archive-keyring.gpg

cat > /etc/apt/sources.list.d/syncthing.list <<'EOF'
deb [signed-by=/etc/apt/keyrings/syncthing-archive-keyring.gpg] https://apt.syncthing.net/ syncthing stable
EOF

apt-get update
DEBIAN_FRONTEND=noninteractive apt-get install --yes syncthing

systemctl enable --now "syncthing@${target_user}.service"
systemctl --no-pager --full status "syncthing@${target_user}.service"
