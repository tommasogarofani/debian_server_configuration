# Tailscale

This repository installs and connects a Debian server to a Tailscale
network (tailnet) using [`scripts/tailscale-setup.sh`](../scripts/tailscale-setup.sh).
Tailscale provides a private network between approved devices, so the server
can be reached using its Tailscale address instead of exposing SSH directly to
the public internet.

## Prerequisites

- Debian with `sudo` access.
- An existing Tailscale account and tailnet.
- Internet access during installation and the first connection.
- A second terminal available for testing the connection.

## Install and connect

From the repository root, run:

```bash
sudo bash ./scripts/tailscale-setup.sh
```

The official installer invoked by the script:

1. Installs Tailscale using the official installation script.
2. Starts Tailscale and prints an authentication URL if the server is not
   already authenticated.
3. Displays the current Tailscale status.

Open the authentication URL in a browser and approve the server for the
tailnet. After authentication, run the status command again if necessary:

```bash
sudo tailscale status
```

The script does not configure SSH or change firewall rules. Configure SSH
separately with [`docs/ssh_config.md`](ssh_config.md), then use the Tailscale
hostname or address when connecting:

```bash
ssh user@server-name
```

To find the server's Tailscale IPv4 address:

```bash
tailscale ip -4
```

## Verify connectivity

From another device already connected to the same tailnet:

```bash
tailscale status
ping <tailscale-ip>
ssh user@<tailscale-ip>
```

Keep the existing server session open while testing SSH from the Tailscale
network.

## Useful operations

Check the service and connection:

```bash
sudo systemctl status tailscaled
sudo tailscale status
```

Disconnect the server from the tailnet without uninstalling Tailscale:

```bash
sudo tailscale logout
```

Re-authenticate it later with:

```bash
sudo tailscale up
```

## Troubleshooting

- If `tailscale up` reports that authentication is required, open the URL
  printed by the command and approve the device.
- If the service is not running, start it and inspect its recent logs:

  ```bash
  sudo systemctl restart tailscaled
  sudo journalctl -u tailscaled -n 50 --no-pager
  ```

- If SSH works via the LAN address but not via Tailscale, verify that both
  devices are connected to the same tailnet and that the SSH service is
  listening on the server.
- Do not publish authentication keys or other Tailscale credentials in this
  repository.
