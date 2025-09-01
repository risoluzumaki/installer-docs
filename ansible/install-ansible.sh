#!/bin/bash
set -e

echo "Menambahkan repository Ansible..."
sudo apt update
sudo apt install -y software-properties-common
sudo add-apt-repository --yes --update ppa:ansible/ansible

echo "Install Ansible..."
sudo apt install -y ansible

echo "Verifikasi instalasi Ansible:"
ansible --version