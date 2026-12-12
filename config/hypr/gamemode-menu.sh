#!/usr/bin/env bash

STATE_FILE="/tmp/hypr_gamemode_active"

chosen=$(printf "Balance\nGamemode" | rofi -dmenu -i -p "Mode" \
    -theme-str 'window { location: northeast; 
anchor: northeast; 
x-offset: 0px; 
y-offset: 8px; 
width: 280px; } 
listview { lines: 2; }')

case "$chosen" in
    "Balance")
        [ -f "$STATE_FILE" ] && ~/.config/hypr/gamemode.sh
        command -v powerprofilesctl >/dev/null && powerprofilesctl set balanced
        ;;
    "Gamemode")
        [ ! -f "$STATE_FILE" ] && ~/.config/hypr/gamemode.sh
        command -v powerprofilesctl >/dev/null && powerprofilesctl set performance
        ;;
esac

