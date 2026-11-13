#!/usr/bin/env bash

set -Eeuo pipefail

readonly SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
readonly REPOSITORY_ROOT="$(cd -- "${SCRIPT_DIR}/.." && pwd)"
readonly SSH_CONFIG_SOURCE="${REPOSITORY_ROOT}/config/ssh/99-hardening.conf"
readonly SSH_CONFIG_DESTINATION="/etc/ssh/sshd_config.d/99-hardening.conf"

target_user="${SUDO_USER:-${USER}}"

usage() {
    cat <<'EOF'
Usage: install-ssh.sh [--user USER]

Install and configure OpenSSH Server using the repository-managed drop-in
configuration. The target user must already have a non-empty
~/.ssh/authorized_keys file because password authentication is disabled.
EOF
}

fail() {
    printf 'Error: %s\n' "$*" >&2
    exit 1
}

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
[[ -r "${SSH_CONFIG_SOURCE}" ]] || fail "configuration file not found: ${SSH_CONFIG_SOURCE}"
command -v apt-get >/dev/null || fail "apt-get is required"
command -v systemctl >/dev/null || fail "systemctl is required"

if ! command -v sshd >/dev/null; then
    apt-get update
    DEBIAN_FRONTEND=noninteractive apt-get install --yes openssh-server
fi

user_entry="$(getent passwd "${target_user}")" ||
    fail "user does not exist: ${target_user}"
user_home="$(cut -d: -f6 <<<"${user_entry}")"
authorized_keys="${user_home}/.ssh/authorized_keys"

[[ -s "${authorized_keys}" ]] ||
    fail "${authorized_keys} is missing or empty; refusing to disable password authentication"

install -d -o root -g root -m 0755 /etc/ssh/sshd_config.d
install -o root -g root -m 0644 \
    "${SSH_CONFIG_SOURCE}" \
    "${SSH_CONFIG_DESTINATION}"

sshd -t || fail "OpenSSH configuration validation failed"

systemctl enable ssh
if systemctl is-active --quiet ssh; then
    systemctl reload ssh
else
    systemctl start ssh
fi

printf 'OpenSSH configured successfully for %s.\n' "${target_user}"
