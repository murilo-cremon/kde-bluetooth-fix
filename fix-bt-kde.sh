#!/usr/bin/env bash

set -e

echo "========================================"
echo "  Bluetooth Fix — Fedora KDE"
echo "========================================"
echo ""

# Disable Bluetooth autosuspend
echo "[1/3] Disabling Bluetooth power saving (autosuspend)..."
echo 'options btusb enable_autosuspend=n' | sudo tee /etc/modprobe.d/bluetooth-autosuspend.conf > /dev/null
sudo modprobe -r btusb 2>/dev/null || true
sudo modprobe btusb

STATUS=$(cat /sys/module/btusb/parameters/enable_autosuspend)
if [ "$STATUS" = "N" ]; then
    echo "      Autosuspend successfully disabled."
else
    echo "      Failed to disable autosuspend. Please check manually."
fi

# Fix PipeWire audio priority
echo "[2/3] Setting PipeWire audio priority..."
sudo tee /etc/security/limits.d/pipewire.conf > /dev/null <<LIMITS
@pipewire - rtprio 95
@pipewire - nice -19
@pipewire - memlock unlimited
LIMITS

sudo usermod -aG pipewire "$USER"
echo "      PipeWire priority configured."

# Restart Bluetooth service
echo "[3/3] Restarting Bluetooth service..."
sudo systemctl restart bluetooth

echo "      Bluetooth service restarted."
echo ""
echo "========================================"
echo "  All done!"
echo "  Please log out and back in to apply all changes."
echo "========================================"