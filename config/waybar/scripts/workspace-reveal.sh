#!/usr/bin/env bash

CSS_FILE="$HOME/.config/waybar/workspace-reveal.css"
REVEAL_SECONDS=2
TIMER_PID=""

# Start hidden
echo "" > "$CSS_FILE"

reveal_modules() {
  # Cancel any pending hide timer if switching workspaces rapidly
  if [ -n "$TIMER_PID" ] && kill -0 "$TIMER_PID" 2>/dev/null; then
    kill "$TIMER_PID" 2>/dev/null
  fi

  # Force opacity: 1 and tell Waybar to reload CSS
  cat << 'EOF' > "$CSS_FILE"
window#waybar .modules-left,
window#waybar .modules-right {
  opacity: 1;
}
EOF
  pkill -SIGUSR2 waybar

  # Hide again after delay
  (
    sleep "$REVEAL_SECONDS"
    echo "" > "$CSS_FILE"
    pkill -SIGUSR2 waybar
  ) &
  TIMER_PID=$!
}

# Listen to Hyprland workspace events
socat -U - "UNIX-CONNECT:$XDG_RUNTIME_DIR/hypr/$HYPRLAND_INSTANCE_SIGNATURE/.socket2.sock" | while read -r line; do
  case "$line" in
    workspace\>\>*|focusedmon\>\>*)
      reveal_modules
      ;;
  esac
done

