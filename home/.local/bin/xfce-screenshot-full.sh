#!/bin/sh
[ -f "$HOME/.local/bin/script-commons" ] && . "$HOME/.local/bin/script-commons"
xfce4-screenshooter -f -o "satty --filename"
