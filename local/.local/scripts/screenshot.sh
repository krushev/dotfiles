#!/usr/bin/env sh
# Take a screenshot on wayland with swaymsg, jq, grim, slurp, and swappy
#
# Make sure the script is executable (chmod +x ./screenshot.sh)
#
# If you don't use sway, replace `swaymsg` with whatever your window manager
# gives you to query window information.
#
# Example sway configuration
#
# bindsym Print             exec ~/.local/bin/screenshot.sh region
# bindsym Shift+Print       exec ~/.local/bin/screenshot.sh window
# bindsym Ctrl+Print        exec ~/.local/bin/screenshot.sh output
# bindsym Ctrl+Shift+Print  exec ~/.local/bin/screenshot.sh all


# region|window|output|all
mode="$1"

case $mode in
    "region")
        # grim -g "$(slurp)" - | swappy -f -
		grim -g "$(slurp -c '#ff0000ff')" -t ppm - | tensaku --initial-tool arrow --filename - --output-filename ~/Pictures/Screenshots/tensaku-$(date '+%Y%m%d-%H:%M:%S').png
        ;;
    "window")
      case "${XDG_CURRENT_DESKTOP:-}" in
        niri)     niri msg action screenshot-window --write-to-disk=false && sleep 0.3 && wl-paste --type image/png | tensaku --initial-tool arrow --filename - --output-filename ~/Pictures/Screenshots/tensaku-$(date '+%Y%m%d-%H:%M:%S').png ;;
        *)        echo "Unknown or unset" ;;
      esac
        ;;
    "output")
      case "${XDG_CURRENT_DESKTOP:-}" in
        niri)     niri msg action screenshot-screen --write-to-disk=false && sleep 0.3 && wl-paste --type image/png | tensaku --initial-tool arrow --filename - --output-filename ~/Pictures/Screenshots/tensaku-$(date '+%Y%m%d-%H:%M:%S').png ;;
        *)        echo "Unknown or unset" ;;
      esac
        ;;
    "all")
        grim - | tensaku --initial-tool arrow --filename - --output-filename ~/Pictures/Screenshots/tensaku-$(date '+%Y%m%d-%H:%M:%S').png
        ;;
    *)
        echo >&2 "unsupported command \"$mode\""
        echo >&2 "Usage:"
        echo >&2 "screenshot.sh <region|window|output|all>"
        exit 1
esac
