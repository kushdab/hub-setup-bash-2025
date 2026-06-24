#!/bin/bash

# hub-setup-bash-2025
# Standardized environment setup for Kenyan Innovation Hubs
# Targets: Ubuntu 22.04+ / Debian based systems

set -e

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}===========================================${NC}"
echo -e "${GREEN}   Hub Setup Bash 2025 - Kenyan Tech Hubs   ${NC}"
echo -e "${BLUE}===========================================${NC}"

# 1. Update and Upgrade System
echo -e "\n[1/7] Updating system packages..."
sudo apt update && sudo apt upgrade -y

# 2. Set Local Timezone (Nairobi)
echo -e "\n[2/7] Configuring timezone to Africa/Nairobi..."
sudo timedatectl set-timezone Africa/Nairobi

# 3. Install Essential Build Tools
echo -e "\n[3/7] Installing build essentials and utilities..."
sudo apt install -y build-essential curl wget git jq zip unzip software-properties-common ca-certificates

# 4. Install Programming Runtimes
echo -e "\n[4/7] Installing Python, Node.js, and PHP..."

# Python 3 and Pip
sudo apt install -y python3-pip python3-dev

# Node.js (LTS via Nodesource)
curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
sudo apt install -y nodejs

# 5. Install Docker & Docker Compose
echo -e "\n[5/7] Installing Docker Ecosystem..."
sudo install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg --yes
sudo chmod a+r /etc/apt/keyrings/docker.gpg

echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu $(. /etc/os-release && echo "$VERSION_CODENAME") stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

sudo apt update
sudo apt install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

# Add current user to docker group
sudo usermod -aG docker $USER

# 6. Global Git Configuration (Template)
echo -e "\n[6/7] Setting up Git defaults..."
git config --global init.defaultBranch main
git config --global pull.rebase false

# 7. Hub Welcome Banner
echo -e "\n[7/7] Finalizing environment..."
cat << 'EOF' >> ~/.bashrc

# Hub Setup Bash 2025 Customizations
echo -e "\033[1;32mWelcome to your Dev Environment @ Kenyan Innovation Hubs\033[0m"
echo -e "Time: $(date) | Timezone: Africa/Nairobi"
echo -e "Happy Coding! 🇰🇪\n"
EOF

echo -e "\n${GREEN}Setup Complete!${NC}"
echo -e "Please log out and log back in (or run 'source ~/.bashrc') for all changes to take effect."
echo -e "Docker group permissions require a restart of your session."