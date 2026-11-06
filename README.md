# Debian Server Configuration

## Overview
This repository is intended to collect configuration files and scripts for setting up a Debian server.
At present, it contains the project documentation only.

### What's inside

- `scripts/`: Contains shell scripts for automating server setup and configuration.
- `docker/`: Contains Dockerfiles and related configuration for containerized applications.
- `config/`: Contains configuration files for various services and applications.


```text
debian_server_configuration/
   ├── config/
   ├── docker/
   ├── scripts/
   ├── .gitignore
   └── README.md
```

## Quick Start

### Prerequisites
- A minimal server installation
- Sudo privilges for the user executing the scripts
- Internet connection for downloading packages and updates

### Installation
1. Clone the repository:
   ```bash
   git clone https://github.com/tommasogarofani/debian-server-configuration.git
   cd debian-server-configuration
   ```

## Contributing
Contributions are welcome! Please fork the repository or make an issue and submit a pull request with your changes.

### Rules for Contributing
- Follow the existing code style and conventions.
- Ensure that your code is well-documented and tested.
- Commits should be atomic and messages should be clear and descriptive.

## Credits
- [Tommaso Garofani](https://github.com/tommasogarofani) - Project maintainer and primary contributor.