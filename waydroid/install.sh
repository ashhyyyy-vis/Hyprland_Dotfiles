#!/bin/bash

set -e

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

sudo mkdir -p /etc/systemd/system/waydroid-container.service.d

sudo cp \
    "$SCRIPT_DIR/override.conf" \
    /etc/systemd/system/waydroid-container.service.d/override.conf

sudo systemctl daemon-reload

echo "Waydroid configuration installed."
