#!/bin/bash

udevadm monitor --udev --subsystem-match=power_supply |
while read -r _; do
    if [ "$(cat /sys/class/power_supply/ADP0/online)" = "1" ]; then
        notify-send "Power" "Plugged in 🔌"
    else
        notify-send "Power" "Running on battery 🔋"
    fi
done
