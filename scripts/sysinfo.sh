#!/bin/bash

cpu=$(grep -o "^[^ ]*" /proc/loadavg)
mem=$(free -m | awk '/Mem:/ {printf "%.0f%%", $3/$2*100}')
vol=$(pactl get-sink-volume @DEFAULT_SINK@ | grep -o "[0-9]*%" | head -1)

echo "CPU $cpu  RAM $mem  VOL $vol"
