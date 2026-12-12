#!/usr/bin/env bash

STATE_FILE="/tmp/hypr_gamemode_active"

if [ ! -f "$STATE_FILE" ]; then
    touch "$STATE_FILE"

    # Disable animations, shadows, blur, rounding, gaps, and opacity
    hyprctl eval 'hl.config({ animations = { enabled = false }, decoration = { shadow = { enabled = false }, blur = { enabled = false }, active_opacity = 1.0, inactive_opacity = 1.0, fullscreen_opacity = 1.0, rounding = 0 }, general = { gaps_in = 0, gaps_out = 0, border_size = 1 } })'

    # Override per-window opacity and Waybar layer blur/animations
    hyprctl eval 'hl.window_rule({ name = "gamemode-opacity", match = { class = ".*" }, opacity = 1.0 })'
    hyprctl eval 'hl.layer_rule({ name = "gamemode-waybar", match = { namespace = "waybar" }, blur = false, no_anim = true })'

    # Keep Feral GameMode active in the background
    if command -v gamemoderun >/dev/null; then
        gamemoderun sleep infinity >/dev/null 2>&1 &
        echo $! > /tmp/hypr_gamemode_pid
    fi

    notify-send "GameMode" "ON"
else
    rm -f "$STATE_FILE"

    # Stop background Feral GameMode
    if [ -f /tmp/hypr_gamemode_pid ]; then
        kill "$(cat /tmp/hypr_gamemode_pid)" 2>/dev/null
        rm -f /tmp/hypr_gamemode_pid
    fi

    # Reload hyprland.lua to restore everything
    hyprctl reload

    # Spawn Waybar if it isn't currently running
    pgrep -x waybar >/dev/null || waybar >/dev/null 2>&1 &

    notify-send "GameMode" "OFF"
fi

