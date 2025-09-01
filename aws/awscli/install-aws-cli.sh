#!/bin/bash
set -e

echo "Mengunduh installer AWS CLI v2..."
curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"

echo "Ekstrak installer..."
unzip awscliv2.zip

echo "Install AWS CLI..."
sudo ./aws/install

echo "Verifikasi instalasi AWS CLI:"
aws --version

echo "Dokumentasi AWS CLI:"
echo "https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html"