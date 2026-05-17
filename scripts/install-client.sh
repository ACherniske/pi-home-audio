#!/usr/bin/env bash

set -e

echo "Installing snapclient..."
sudo apt update
sudo apt install -y snapclient

echo "Enabling snapclient..."
sudo systemctl enable --now snapclient

echo ""
echo "Client installation complete."

