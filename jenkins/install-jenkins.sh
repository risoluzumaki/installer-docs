#!/bin/bash
set -e

echo "Menambahkan repository Jenkins..."
curl -fsSL https://pkg.jenkins.io/debian-stable/jenkins.io-2023.key | sudo tee \
  /usr/share/keyrings/jenkins-keyring.asc > /dev/null
echo deb [signed-by=/usr/share/keyrings/jenkins-keyring.asc] \
  https://pkg.jenkins.io/debian-stable binary/ | sudo tee \
  /etc/apt/sources.list.d/jenkins.list > /dev/null

echo "Update package index..."
sudo apt update

echo "Install Java (Jenkins membutuhkan Java)..."
sudo apt install -y openjdk-17-jdk

echo "Install Jenkins..."
sudo apt install -y jenkins

echo "Enable dan start Jenkins service..."
sudo systemctl enable jenkins
sudo systemctl start jenkins

echo "Status Jenkins:"
sudo systemctl status jenkins --no-pager

echo "Jenkins terinstall. Untuk akses web, buka:"
echo "http://localhost:8080"
echo "Membuka browser..."