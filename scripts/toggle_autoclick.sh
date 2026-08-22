#!/bin/bash

BINARY="/home/bucya/projects/autoclicker/autoclicker"

if pgrep -x "autoclicker" > /dev/null
then
    pkill -x "autoclicker"
    # The error you saw (ServiceUnknown) usually means a notification daemon isn't running
    # We will wrap it in a check so it doesn't break the script
    notify-send "Autoclicker" "Stopped" -t 1000 || echo "Stopped"
else
    # REMOVED sudo here. udev + input group handles this.
    "$BINARY" & 
    notify-send "Autoclicker" "Started" -t 1000 || echo "Started"
fi
