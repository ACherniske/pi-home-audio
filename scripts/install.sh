#!/bin/bash

set -e

echo "Updating packages..."
sudo apt update

echo "Installing packages..."

sudo apt install -y \
snapserver \
shairport-sync \
pipewire \
pipewire-pulse \
pulseaudio-utils \
avahi-daemon

echo "Enabling PipeWire user services..."

systemctl --user enable pipewire
systemctl --user enable wireplumber

systemctl --user restart pipewire
systemctl --user restart wireplumber

echo "Installation complete."

