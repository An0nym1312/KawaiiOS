#!/bin/bash

choice=$(echo -e " ロック\n󰽥 休息\n󰒲 深睡眠\n 再起動\n シャットダウン" | wofi --dmenu --width 300 --height 280 --insensitive --prompt "")

case "$choice" in
  *ロック*) hyprlock ;;
  *休息*) systemctl suspend ;;
  *深睡眠*) systemctl hibernate ;;
  *再起動*) systemctl reboot ;;
  *シャットダウン*) systemctl poweroff ;;
esac
