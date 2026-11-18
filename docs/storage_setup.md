# Storage setup

This guide prepares a secondary disk for server storage and mounts it
permanently at `/mnt/nas_storage`. It also creates separate directories for
the Samba share and Syncthing data.

## Identify and format the disk

Identify the secondary disk before changing it. The commands below erase the
selected device, so verify its size, model, serial number, and mount point
carefully:

```bash
lsblk -o NAME,SIZE,MODEL,SERIAL,TYPE,MOUNTPOINT
```

Replace `/dev/sdb` in the following commands with the correct device. These
commands remove existing filesystem signatures and create an ext4 filesystem:

```bash
sudo wipefs -a /dev/sdb
sudo mkfs.ext4 -m 2 -T largefile4 -L nas_storage /dev/sdb
```

## Configure the permanent mount

Create the mount point and retrieve the filesystem UUID:

```bash
sudo mkdir -p /mnt/nas_storage
sudo blkid /dev/sdb
```

Add the following line to `/etc/fstab`, replacing `TUO-UUID-QUI` with the UUID
returned by `blkid`:

```text
UUID=TUO-UUID-QUI /mnt/nas_storage ext4 defaults,noatime,nofail 0 2
```

Reload systemd, mount the filesystem, and assign ownership to the regular
server user:

```bash
sudo systemctl daemon-reload
sudo mount -a
sudo chown -R tommaso:tommaso /mnt/nas_storage
```

Replace `tommaso:tommaso` when a different user should own the storage.

## Create service directories

Keep the system-created `lost+found` directory untouched and create separate
directories for each service:

```bash
mkdir -p /mnt/nas_storage/share /mnt/nas_storage/sync
```

- `/mnt/nas_storage/share` is exposed through Samba.
- `/mnt/nas_storage/sync` is reserved for Syncthing.

b