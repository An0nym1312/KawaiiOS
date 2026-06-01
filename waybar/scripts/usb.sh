#!/bin/bash

notify() {
    notify-send "󰥂 USB Manager" "$1"
}

# Nur mountbare Partitionen anzeigen
chosen=$(lsblk -lpno NAME,SIZE,LABEL,MOUNTPOINT | grep "/dev/sd" | wofi --dmenu -i -p "USB Device")

[ -z "$chosen" ] && exit 0

part=$(echo "$chosen" | awk '{print $1}')

mountpoint=$(lsblk -no MOUNTPOINT "$part")

action=$(echo -e "Mount\nUnmount\nOpen in Thunar" | wofi --dmenu -i -p "Action")

case "$action" in

"Mount")
    if udisksctl mount -b "$part"; then
        mp=$(lsblk -no MOUNTPOINT "$part")

        notify "󰄬 Mounted

󰉋 $mp"
    else
        notify "󰅖 Mount failed"
    fi
    ;;

"Unmount")
    if udisksctl unmount -b "$part"; then
        notify "󰜺 Unmounted"
    else
        notify "󰅖 Unmount failed"
    fi
    ;;

"Open in Thunar")
    if [ -n "$mountpoint" ]; then
        thunar "$mountpoint"
        notify "󰉋 Opening

$mountpoint"
    else
        notify "󰅖 Device not mounted"
    fi
    ;;
esac
