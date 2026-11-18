# Samba setup

This guide installs Samba and exposes only the NAS share at
`/mnt/nas_storage/share`. The installation script
[`scripts/samba-setup.sh`](../scripts/samba-setup.sh) installs the package; the
configuration steps below must then be completed manually.

## Install Samba

Install the package:

```bash
sudo apt update
sudo apt install -y samba
```

## Configure the share

Back up the existing configuration and open it:

```bash
sudo cp /etc/samba/smb.conf /etc/samba/smb.conf.bak
sudo nano /etc/samba/smb.conf
```

To expose only the NAS share, comment out or remove the default `[homes]`,
`[printers]`, and `[print$]` sections. Setting `browseable = no` only hides a
share from discovery; it does not prevent access when its name is known.

Add this section at the end of the file:

```ini
[Share]
   path = /mnt/nas_storage/share
   browseable = yes
   read only = no
   create mask = 0755
   directory mask = 0755
   valid users = tommaso
```

Replace `tommaso` with the local user that owns the share when necessary.

Validate the configuration before restarting Samba:

```bash
testparm
```

## Create the Samba password and start the service

Samba uses a password separate from the local login password:

```bash
sudo smbpasswd -a tommaso
sudo systemctl restart smbd
sudo systemctl enable smbd
```

Check that the service is running:

```bash
sudo systemctl is-active smbd
```

## Connect from Nautilus

On the local network, the server may appear automatically under **Network**
when mDNS/Avahi is available. To connect directly, press `Ctrl+L` and use:

```text
smb://<server-ip>/Share
```

For a Tailscale connection, use the server's Tailscale IP. mDNS discovery
does not normally cross the VPN:

```text
smb://<ip-tailscale-del-server>/Share
```

