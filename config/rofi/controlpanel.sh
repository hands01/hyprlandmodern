OPTIONS="$WIFI_LABEL\n    Wi-Fi Menu\n$BT_LABEL\n    BT Devices\n  Audio\n  Brightness\n    Power"

    CHOSEN=$(echo -e "$OPTIONS" | rofi -dmenu \
        -mesg " $DATE_INFO  •   $BAT_INFO" \
        -theme ~/.config/rofi/controlpanel.rasi)
