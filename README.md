# Hub Setup Bash 2025

An automated provisioning suite designed for Kenyan innovation hubs (Nairobi, Kisumu, Mombasa, Eldoret) to ensure every developer starts with a consistent, production-ready environment.

## Included in the Box

- **OS Optimization**: Updates, upgrades, and local timezone (`Africa/Nairobi`).
- **Core Tools**: `git`, `curl`, `jq`, `build-essential`.
- **Languages**: Node.js (LTS), Python 3, Pip.
- **Containerization**: Docker CE & Docker Compose.
- **User Experience**: Custom bash banner and localized configurations.

## Usage

1. **Clone the repository:**
   ```bash
   git clone https://github.com/yourhub/hub-setup-bash-2025.git
   cd hub-setup-bash-2025
   ```

2. **Make the script executable:**
   ```bash
   chmod +x provision.sh
   ```

3. **Run the provisioner:**
   ```bash
   ./provision.sh
   ```

4. **Apply changes:**
   ```bash
   source ~/.bashrc
   ```

## Prerequisites

- Ubuntu 22.04 LTS or newer recommended.
- Sudo privileges.
- Active internet connection.

## License
MIT - Feel free to fork and adapt for your specific hub's needs.