#!/bin/bash

chosen=$(nmcli -t -f SSID,SIGNAL dev wifi list | sort -t: -k2 -nr | awk -F: '$1 != "" {print $1 " (" $2 "%)"}' | wofi --dmenu -i -p "WiFi")

ssid=$(echo "$chosen" | sed 's/ (.*//')

if [ -n "$ssid" ]; then
    nmcli dev wifi connect "$ssid"
fi
