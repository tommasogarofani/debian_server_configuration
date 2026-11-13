# Debian Server Configuration

## Overview
This repository collects versioned configuration files, setup scripts, and
documentation for repeatable Debian server provisioning.

### What's inside

- `scripts/`: Contains shell scripts for automating server setup and configuration.
- `docker/`: Contains Dockerfiles and related configuration for containerized applications.
- `config/`: Contains configuration files for various services and applications.
- `docs/`: Contains service-specific setup and operational documentation.


```text
debian_server_configuration/
   ├── config/
   ├── docker/
   ├── scripts/
   ├── docs/
   ├── .gitignore
   └── README.md
```

## Quick Start

### Prerequisites
- A minimal server installation
- Sudo privileges for the user executing the scripts
- Internet connection for downloading packages and updates

### Installation
1. Clone the repository:
   ```bash
   git clone https://github.com/tommasogarofani/debian-server-configuration.git
   cd debian-server-configuration
   ```

### Configure OpenSSH

After adding a public key to the target user's `~/.ssh/authorized_keys`, run:

```bash
sudo ./scripts/install-ssh.sh --user <username>
```

See [`docs/ssh_config.md`](docs/ssh_config.md) for prerequisites, verification,
and troubleshooting.

### Configure Tailscale

Install and connect the server to a Tailscale network:

```bash
sudo bash ./scripts/tailscale-setup.sh
```

See [`docs/tailscale_setup.md`](docs/tailscale_setup.md) for prerequisites,
verification, and troubleshooting.

## Contributing
Contributions are welcome! Please fork the repository or make an issue and submit a pull request with your changes.

### Rules for Contributing
- Follow the existing code style and conventions.
- Ensure that your code is well-documented and tested.
- Commits should be atomic and messages should be clear and descriptive.

## Credits
- [Tommaso Garofani](https://github.com/tommasogarofani) - Project maintainer and primary contributor.