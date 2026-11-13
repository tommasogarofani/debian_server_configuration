# Debian Server Configuration

## Overview

This repository collects versioned configuration files, setup scripts, and
documentation for repeatable Debian server provisioning. Service-specific
procedures are documented separately under `docs/`.

## Repository structure

- `config/`: Managed configuration files.
- `docker/`: Dockerfiles and container-related configuration.
- `docs/`: Setup and operational documentation.
- `scripts/`: Automation scripts for server setup and configuration.

```text
debian_server_configuration/
├── config/
├── docker/
├── docs/
├── scripts/
├── .gitignore
└── README.md
```

## Quick start

### Prerequisites

- A minimal Debian installation.
- Sudo privileges for the user executing setup scripts.
- Internet access when a procedure requires packages or updates.

### Installation

1. Clone the repository:

   ```bash
   git clone https://github.com/tommasogarofani/debian-server-configuration.git
   cd debian-server-configuration
   ```

2. Read the relevant guide in [`docs/`](docs/) before running a setup script.
3. Execute only the scripts required for the intended server configuration.

## Contributing

Contributions are welcome. Please open an issue or submit a pull request with
focused, documented changes.

### Rules for contributing

- Follow the existing code style and conventions.
- Keep service-specific instructions in `docs/`.
- Ensure that scripts and documentation are tested before submitting changes.
- Keep commits atomic and messages clear and descriptive.

## Credits

- [Tommaso Garofani](https://github.com/tommasogarofani) - Project maintainer
  and primary contributor.
