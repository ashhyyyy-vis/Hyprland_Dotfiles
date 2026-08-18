#!/bin/bash

# Define the path to your file-based variable
VAR_FILE="$HOME/.config/hypr/scripts/.my_state_var"

# Read the current value (default to 0 if the file doesn't exist)
if [ -f "$VAR_FILE" ]; then
    CURRENT_VALUE=$(cat "$VAR_FILE")
else
    CURRENT_VALUE=0
fi


NEW_VALUE=$(( (CURRENT_VALUE + 1) % 4 ))


echo "$NEW_VALUE" > "$VAR_FILE"


hyprctl eval "hl.monitor({ output = 'eDP-1', mode = '1920x1080@59.997', position = '0x0', scale = 1, transform = $NEW_VALUE })"

