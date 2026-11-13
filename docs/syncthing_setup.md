# Syncthing

This repository installs and configures Syncthing on a Debian server using
[`scripts/syncthing_setup.sh`](../scripts/syncthing_setup.sh). Syncthing
provides peer-to-peer file synchronization between approved devices.

## Prerequisites

- Debian with `sudo` access.
- Internet access during installation and the first connection.
- A second terminal available for testing the connection.

## Installation

From the repository root, run the script as root and identify the regular user
whose Syncthing service should run:

```bash
sudo ./scripts/syncthing_setup.sh --user <username>
```

The script performs the following steps:

1. Installs the required APT and GPG prerequisites.
2. Imports the Syncthing signing key and adds the Syncthing APT repository.
3. Installs the Syncthing package.
4. Enables and starts the per-user service `syncthing@<username>.service`.

Check its status with:

```bash
sudo systemctl status syncthing@<username>
```

The service must run as the regular user, not as `root`, because its
configuration and synchronized folders belong to that user.

## Connection

### SSH tunnel

The Syncthing web interface listens on `127.0.0.1:8384` by default. To access
it securely from a client, open an SSH tunnel:

```bash
ssh -L 8385:127.0.0.1:8384 your_username@server_ip
```

Then open `http://localhost:8385` in the client's browser. Port `8385` avoids
conflicts if Syncthing is also running locally on the client.

### Tailscale connection

If the server and client are connected to the same Tailscale network, the web
interface can be exposed on the server's Tailscale address instead of using an
SSH tunnel. Stop the service before editing its configuration:

```bash
sudo systemctl stop syncthing@<username>
```

As the Syncthing user, back up and edit:

```bash
sudo -u <username> cp \
  /home/<username>/.local/state/syncthing/config.xml \
  /home/<username>/.local/state/syncthing/config.xml.bak
sudo -u <username> nano \
  /home/<username>/.local/state/syncthing/config.xml
```

In the `<gui>` section, set `address` to the server's Tailscale address:

```xml
<address>server_tailscale_ip:8384</address>
```

Start the service again:

```bash
sudo systemctl start syncthing@<username>
```

Do not expose the GUI on a public interface without authentication. Open the
interface from a client on the tailnet and configure a GUI username and
password before using it regularly.

## Verify connectivity

From a client, open the configured address and confirm that the Syncthing
dashboard loads. Also verify the service and recent logs:

```bash
sudo systemctl is-active syncthing@<username>
sudo journalctl -u syncthing@<username> -n 50 --no-pager
```

## Useful operations

Restart the service after changing its configuration:

```bash
sudo systemctl restart syncthing@<username>
```

## Troubleshooting

- If the service starts for the wrong user, rerun the setup script with
  `--user <username>`.
- If the web interface is unavailable, confirm that Syncthing is active and
  that the configured address matches the interface being used.
- If synchronization does not start, verify that both devices are approved
  and that the shared folders are accessible by the service user.
