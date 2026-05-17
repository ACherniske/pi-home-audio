#!/usr/bin/env bash

set -e

echo "Updating system..."
sudo apt update
sudo apt upgrade -y

echo "Installing packages..."
sudo apt install -y \
snapserver \
shairport-sync \
pipewire \
pipewire-pulse \
wireplumber \
avahi-daemon \
curl \
git

echo "Enabling services..."
systemctl --user enable --now pipewire pipewire-pulse wireplumber

sudo systemctl enable snapserver
sudo systemctl enable shairport-sync
sudo systemctl enable avahi-daemon

echo "Installing configs..."
sudo cp configs/snapserver.conf /etc/snapserver.conf
sudo cp configs/shairport-sync.conf /etc/shairport-sync.conf

echo "Restarting services..."
sudo systemctl restart snapserver
sudo systemctl restart shairport-sync

echo ""
echo "Server deployment complete."

