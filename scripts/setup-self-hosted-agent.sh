#!/bin/bash
set -e

echo "Updating system packages and installing Docker + Trivy..."
sudo apt-get update -y
sudo apt-get install -y docker.io curl jq wget apt-transport-https gnupg lsb-release

sudo systemctl enable docker
sudo systemctl start docker

# Grant agent user permissions to Docker daemon socket
sudo usermod -aG docker $USER

# Install Trivy for container image vulnerability scanning
wget -qO - https://github.io | sudo apt-key add -
echo "deb https://github.io $(lsb_release -sc) main" | sudo tee -a /etc/apt/sources.list.d/trivy.list
sudo apt-get update -y
sudo apt-get install -y trivy

echo "Docker and Trivy setup complete. Re-login or restart agent service to apply docker group permissions."
