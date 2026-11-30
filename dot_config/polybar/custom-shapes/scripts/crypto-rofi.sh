#!/usr/bin/env bash

dir="$HOME/.config/polybar/shapes/scripts/rofi"
prices=$(cd ~/repos/poly-crypto && uv run python crypto_polybar.py --list)

rofi -no-config -theme "$dir/message.rasi" -e "$prices"
