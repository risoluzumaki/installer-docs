#!/bin/bash
set -e

echo "Menambahkan HashiCorp GPG key..."
curl -fsSL https://apt.releases.hashicorp.com/gpg | sudo tee /usr/share/keyrings/hashicorp-archive-keyring.gpg > /dev/null

echo "Menambahkan repository HashiCorp ke sources.list.d..."
echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(lsb_release -cs) main" | \
  sudo tee /etc/apt/sources.list.d/hashicorp.list > /dev/null

echo "Update package index..."
sudo apt update

echo "Install Terraform..."
sudo apt install -y terraform

echo "Verifikasi instalasi Terraform:"
terraform -version