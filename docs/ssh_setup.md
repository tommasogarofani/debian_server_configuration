# OpenSSH Server

This repository configures OpenSSH on Debian using a drop-in file under
`/etc/ssh/sshd_config.d/`. The system `sshd_config` is not replaced, which
keeps Debian defaults and package updates intact.

## Prerequisites

- Debian with `sudo` access.
- A user account with an SSH public key already installed.
- A second terminal available for testing before closing the current session.

## Install and configure

On the server, install the public key for the account that will be used for
SSH access:

```bash
mkdir -p ~/.ssh
chmod 700 ~/.ssh
touch ~/.ssh/authorized_keys
chmod 600 ~/.ssh/authorized_keys
```

Add the client's public key to `~/.ssh/authorized_keys` without replacing
existing keys. For example, from the client:

```bash
ssh-copy-id -i ~/.ssh/id_ed25519.pub user@server_ip
```

Then run the repository script as root or with `sudo`:

```bash
sudo ./scripts/ssh_setup.sh.sh --user user
```

The script:

1. Installs `openssh-server` if it is not installed.
2. Installs [`config/ssh/99-hardening.conf`](../config/ssh/99-hardening.conf)
   as `/etc/ssh/sshd_config.d/99-hardening.conf`.
3. Validates the complete OpenSSH configuration with `sshd -t`.
4. Enables SSH at boot and reloads the service without unnecessarily
   terminating active sessions.

The managed settings enable public-key authentication and disable password
authentication. The script refuses to continue if the selected account has no
non-empty `authorized_keys` file, preventing an accidental lockout.

## Verify the connection

Keep the current session open and test from a second terminal:

```bash
ssh -i ~/.ssh/id_ed25519 user@server_ip
```

For troubleshooting, use verbose output:

```bash
ssh -vv user@server_ip
```

## File permissions

The SSH client private key must be readable only by its owner:

```bash
chmod 600 ~/.ssh/id_ed25519
```

On the server, the `.ssh` directory must be private and
`authorized_keys` must not be writable by other users:

```bash
chmod 700 ~/.ssh
chmod 600 ~/.ssh/authorized_keys
```

Do not copy private keys to the server or commit them to this repository.
