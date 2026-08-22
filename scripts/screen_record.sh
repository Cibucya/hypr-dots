#!/bin/bash

# Check if wl-screenrec is running
if pgrep -x wl-screenrec >/dev/null; then
    pkill -x wl-screenrec
else
    wl-screenrec -g "$(slurp)" --audio
fi
