#!/usr/bin/env bash
# Launch the SOLID BLACK (opaque) variant of the custom-faded polybar.
# This is a throwaway/experimental config — your real bar lives in
# ~/.config/polybar/custom-faded/ and is untouched.

DIR="$HOME/.config/polybar/custom-shapes-solidblack"

killall -q polybar
while pgrep -u "$UID" -x polybar >/dev/null; do sleep 1; done

nohup polybar -q main -c "$DIR/config.ini" > /dev/null 2>&1 &

echo "Solid-black polybar launched. Restore your normal bar with:"
echo "  ~/.local/bin/launch-custom-polybar"
